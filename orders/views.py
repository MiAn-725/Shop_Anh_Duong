from decimal import Decimal
import random
import string

from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.db import transaction
from django.db.models import F
from django.shortcuts import get_object_or_404, redirect, render
from django.views.decorators.http import require_POST

from cart.views import get_or_create_cart
from inventory.models import Inventory
from products.models import ProductVariant
from promotions.models import Coupon
from .forms import OrderPlacementForm
from .models import Order, OrderItem
from .services import (
    calculate_shipping_fee,
    evaluate_coupon,
    restore_order_stock,
)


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


def _checkout_context(
    request,
    items,
    form,
    coupon_code='',
    discount_amount=Decimal('0'),
    coupon_error=None,
    applied_coupon=None,
):
    addresses = request.user.addresses.all().order_by('-is_default', '-created_at')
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
            'coupon_code': coupon_code,
        })
    elif not form.is_bound:
        form = OrderPlacementForm(initial={
            'recipient_name': request.user.get_full_name(),
            'recipient_phone': getattr(
                getattr(request.user, 'profile', None), 'phone', ''
            ) or '',
            'coupon_code': coupon_code,
        })

    cart = get_or_create_cart(request)
    subtotal = sum(item.subtotal for item in items)
    shipping_fee = calculate_shipping_fee(subtotal)
    total_amount = max(Decimal('0'), subtotal - discount_amount) + shipping_fee
    return {
        'cart': cart,
        'items': items,
        'addresses': addresses,
        'default_address': default_address,
        'form': form,
        'subtotal': subtotal,
        'shipping_fee': shipping_fee,
        'discount_amount': discount_amount,
        'total_amount': total_amount,
        'coupon_code': coupon_code,
        'coupon_error': coupon_error,
        'applied_coupon': applied_coupon,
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

    subtotal = sum(item.subtotal for item in items)
    coupon_code = request.GET.get('coupon', '').strip().upper()
    applied_coupon, discount_amount, coupon_error = evaluate_coupon(
        coupon_code, items, subtotal
    )
    if applied_coupon:
        coupon_code = applied_coupon.code

    return render(
        request,
        'orders/checkout.html',
        _checkout_context(
            request,
            items,
            OrderPlacementForm(),
            coupon_code=coupon_code,
            discount_amount=discount_amount,
            coupon_error=coupon_error,
            applied_coupon=applied_coupon,
        ),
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
    coupon_code = order_data.get('coupon_code', '')
    coupon, discount_amount, coupon_error = evaluate_coupon(
        coupon_code, items, subtotal, lock_for_update=True
    )
    if coupon_error:
        form.add_error('coupon_code', coupon_error)
        return render(
            request,
            'orders/checkout.html',
            _checkout_context(
                request,
                items,
                form,
                coupon_code=coupon_code,
                coupon_error=coupon_error,
            ),
            status=400,
        )

    shipping_fee = calculate_shipping_fee(subtotal)
    total_amount = max(Decimal('0'), subtotal - discount_amount) + shipping_fee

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
        discount_amount=discount_amount,
        total_amount=total_amount,
        coupon_code=coupon.code if coupon else '',
        note=order_data['note'],
    )
    if coupon:
        Coupon.objects.filter(pk=coupon.pk).update(used_count=F('used_count') + 1)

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


@login_required
@require_POST
@transaction.atomic
def cancel_order(request, order_code):
    order = get_object_or_404(
        Order.objects.select_for_update(),
        order_code=order_code,
        user=request.user,
    )
    if order.status != 'pending':
        messages.error(request, 'Chỉ có thể hủy đơn hàng đang ở trạng thái chờ xác nhận.')
        return redirect('orders:order_detail', order_code=order.order_code)

    order.status = 'cancelled'
    order.save(update_fields=['status', 'updated_at'])
    restore_order_stock(order)
    messages.success(request, f'Đã hủy đơn hàng #{order.order_code}.')
    return redirect('orders:order_detail', order_code=order.order_code)
