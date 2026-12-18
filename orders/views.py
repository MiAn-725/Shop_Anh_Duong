from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.db import transaction
from cart.views import get_or_create_cart
from inventory.models import Inventory
from products.models import ProductVariant
from .forms import OrderPlacementForm
from .models import Order, OrderItem
import random
import string


def generate_order_code():
    """Tạo mã đơn hàng ngẫu nhiên"""
    suffix = ''.join(random.choices(string.ascii_uppercase + string.digits, k=8))
    return f"DH{suffix}"


def _validate_cart_items(items, locked_variants=None, locked_inventories=None):
    for item in items:
        if item.product.status != 'active':
            return f'Sản phẩm "{item.product.name}" hiện không còn được bán.'

        has_variants = item.product.variants.exists()
        if has_variants and item.variant is None:
            return f'Vui lòng chọn size cho sản phẩm "{item.product.name}" trong giỏ hàng.'

        if item.variant:
            if item.variant.product_id != item.product_id:
                return f'Size của "{item.product.name}" không hợp lệ.'
            variant = (locked_variants or {}).get(item.variant_id, item.variant)
            if not variant.is_active:
                return f'Size {variant.size} của "{item.product.name}" hiện không còn bán.'
            if item.quantity > variant.stock_quantity:
                return f'Size {variant.size} của "{item.product.name}" không đủ tồn kho.'
        elif not has_variants:
            if locked_inventories is None:
                inventory = Inventory.objects.filter(product_id=item.product_id).first()
            else:
                inventory = locked_inventories.get(item.product_id)
            if inventory and item.quantity > inventory.quantity:
                return f'"{item.product.name}" không đủ tồn kho.'

    return None


def _checkout_context(request, items, form):
    addresses = request.user.addresses.all()
    default_address = addresses.filter(is_default=True).first() or addresses.first()
    if default_address and not form.is_bound:
        form = OrderPlacementForm(initial={
            'recipient_name': default_address.full_name,
            'recipient_phone': default_address.phone,
            'shipping_address': (
                f'{default_address.street}, {default_address.ward}, '
                f'{default_address.district}, {default_address.province}'
            ),
            'payment_method': 'cod',
        })
    elif not form.is_bound:
        form = OrderPlacementForm(initial={
            'recipient_name': request.user.get_full_name(),
            'recipient_phone': getattr(
                getattr(request.user, 'profile', None), 'phone', ''
            ) or '',
        })

    cart = get_or_create_cart(request)
    return {
        'cart': cart,
        'items': items,
        'addresses': addresses,
        'default_address': default_address,
        'form': form,
        'subtotal': cart.total_price,
        'shipping_fee': 30000,
        'total_amount': cart.total_price + 30000,
    }


@login_required
def checkout(request):
    cart = get_or_create_cart(request)
    items = list(cart.items.select_related('product', 'variant').all())

    if not items:
        messages.warning(request, 'Giỏ hàng của bạn đang trống!')
        return redirect('cart:cart_detail')

    validation_error = _validate_cart_items(items)
    if validation_error:
        messages.error(request, validation_error)
        return redirect('cart:cart_detail')

    return render(
        request,
        'orders/checkout.html',
        _checkout_context(request, items, OrderPlacementForm()),
    )


@login_required
@transaction.atomic
def place_order(request):
    if request.method != 'POST':
        return redirect('orders:checkout')

    cart = get_or_create_cart(request)
    items = list(cart.items.select_related('product', 'variant').all())

    if not items:
        messages.warning(request, 'Giỏ hàng trống!')
        return redirect('cart:cart_detail')

    form = OrderPlacementForm(request.POST)
    if not form.is_valid():
        return render(
            request,
            'orders/checkout.html',
            _checkout_context(request, items, form),
            status=400,
        )

    variant_ids = [item.variant_id for item in items if item.variant_id]
    locked_variants = {
        variant.pk: variant
        for variant in ProductVariant.objects.select_for_update().filter(pk__in=variant_ids)
    }
    non_variant_product_ids = [
        item.product_id for item in items
        if item.variant_id is None and not item.product.variants.exists()
    ]
    locked_inventories = {
        inventory.product_id: inventory
        for inventory in Inventory.objects.select_for_update().filter(
            product_id__in=non_variant_product_ids
        )
    }
    validation_error = _validate_cart_items(
        items,
        locked_variants=locked_variants,
        locked_inventories=locked_inventories,
    )
    if validation_error:
        messages.error(request, validation_error)
        return redirect('cart:cart_detail')

    order_data = form.cleaned_data

    subtotal = sum(item.subtotal for item in items)
    shipping_fee = 30000  # Phí ship cố định 30k (có thể tính động sau)
    total_amount = subtotal + shipping_fee

    # Tạo đơn hàng
    order = Order.objects.create(
        order_code=generate_order_code(),
        user=request.user,
        recipient_name=order_data['recipient_name'],
        recipient_phone=order_data['recipient_phone'],
        shipping_address=order_data['shipping_address'],
        payment_method=order_data['payment_method'],
        subtotal=subtotal,
        shipping_fee=shipping_fee,
        total_amount=total_amount,
        note=order_data['note'],
    )

    # Tạo chi tiết đơn hàng
    for item in items:
        OrderItem.objects.create(
            order=order,
            product=item.product,
            variant=item.variant,
            product_name=item.product.name,
            product_sku=item.product.sku,
            variant_size=item.variant.size if item.variant else '',
            quantity=item.quantity,
            unit_price=item.product.current_price,
            subtotal=item.subtotal,
        )
        if item.variant:
            variant = locked_variants[item.variant_id]
            variant.stock_quantity -= item.quantity
            variant.save(update_fields=['stock_quantity'])
        else:
            inventory = locked_inventories.get(item.product_id)
            if inventory:
                inventory.quantity -= item.quantity
                inventory.save(update_fields=['quantity', 'updated_at'])

    # Xóa giỏ hàng
    cart.items.all().delete()

    messages.success(request, f'Đặt hàng thành công! Mã đơn hàng: {order.order_code}')
    return redirect('orders:order_success', order_code=order.order_code)


@login_required
def order_success(request, order_code):
    order = get_object_or_404(Order, order_code=order_code, user=request.user)
    return render(request, 'orders/order_success.html', {'order': order})


@login_required
def order_detail(request, order_code):
    order = get_object_or_404(Order, order_code=order_code, user=request.user)
    items = order.items.select_related('product').all()
    return render(request, 'orders/order_detail.html', {'order': order, 'items': items})
