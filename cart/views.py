from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.db import transaction
from django.http import JsonResponse
from inventory.models import Inventory
from orders.services import FREE_SHIPPING_THRESHOLD, calculate_shipping_fee
from products.models import Product, ProductVariant
from .models import Cart, CartItem


def get_or_create_cart(request):
    """Lấy hoặc tạo giỏ hàng (hỗ trợ cả người dùng đăng nhập và vãng lai)"""
    if request.user.is_authenticated:
        cart, _ = Cart.objects.get_or_create(user=request.user)
    else:
        if not request.session.session_key:
            request.session.create()
        session_key = request.session.session_key
        cart, _ = Cart.objects.get_or_create(session_key=session_key, user=None)
    return cart


@transaction.atomic
def merge_session_cart_to_user(session_key, user):
    """Gộp giỏ hàng khách vãng lai (theo session_key) vào giỏ của tài khoản khi đăng nhập."""
    if not session_key or not user or not user.is_authenticated:
        return

    guest_cart = Cart.objects.filter(session_key=session_key, user__isnull=True).first()
    if not guest_cart:
        return

    guest_items = list(guest_cart.items.select_related('product', 'variant').all())
    if not guest_items:
        guest_cart.delete()
        return

    user_cart, _ = Cart.objects.get_or_create(user=user)
    for guest_item in guest_items:
        product = guest_item.product
        variant = guest_item.variant
        if product.status != 'active':
            continue

        has_variants = product.variants.exists()
        if has_variants and (variant is None or variant.product_id != product.pk or not variant.is_active):
            continue
        if not has_variants and variant is not None:
            continue

        existing = CartItem.objects.filter(
            cart=user_cart, product=product, variant=variant
        ).first()
        desired_qty = guest_item.quantity + (existing.quantity if existing else 0)

        if variant:
            max_qty = variant.stock_quantity
        else:
            inventory = Inventory.objects.filter(product=product).first()
            max_qty = inventory.quantity if inventory else None

        if max_qty is not None:
            if max_qty <= 0:
                continue
            desired_qty = min(desired_qty, max_qty)

        if existing:
            existing.quantity = desired_qty
            existing.save(update_fields=['quantity'])
        else:
            CartItem.objects.create(
                cart=user_cart,
                product=product,
                variant=variant,
                quantity=desired_qty,
            )

    guest_cart.delete()


def cart_detail(request):
    cart = get_or_create_cart(request)
    items = cart.items.select_related('product', 'variant').prefetch_related('product__images').all()
    subtotal = cart.total_price
    shipping_fee = calculate_shipping_fee(subtotal)
    total_amount = subtotal + shipping_fee
    remaining_for_free_shipping = max(0, FREE_SHIPPING_THRESHOLD - subtotal)
    return render(request, 'cart/cart_detail.html', {
        'cart': cart,
        'items': items,
        'subtotal': subtotal,
        'shipping_fee': shipping_fee,
        'total_amount': total_amount,
        'free_shipping_threshold': FREE_SHIPPING_THRESHOLD,
        'remaining_for_free_shipping': remaining_for_free_shipping,
    })


def cart_add(request, product_id):
    product = get_object_or_404(Product, pk=product_id, status='active')
    try:
        quantity = int(request.POST.get('quantity', 1))
    except (TypeError, ValueError):
        messages.error(request, 'Số lượng không hợp lệ.')
        return redirect('products:product_detail', slug=product.slug)

    if quantity < 1:
        messages.error(request, 'Số lượng phải lớn hơn 0.')
        return redirect('products:product_detail', slug=product.slug)

    has_variants = product.variants.exists()
    variant = None
    variant_id = request.POST.get('variant')
    if has_variants:
        try:
            variant_id = int(variant_id)
        except (TypeError, ValueError):
            variant_id = None
        variant = ProductVariant.objects.filter(pk=variant_id, product=product, is_active=True).first()
        if variant is None:
            messages.error(request, 'Vui lòng chọn size sản phẩm.')
            return redirect('products:product_detail', slug=product.slug)
        if variant.stock_quantity < quantity:
            messages.error(request, f'Size {variant.size} hiện chỉ còn {variant.stock_quantity} sản phẩm.')
            return redirect('products:product_detail', slug=product.slug)
    elif variant_id:
        messages.error(request, 'Size sản phẩm không hợp lệ.')
        return redirect('products:product_detail', slug=product.slug)

    cart = get_or_create_cart(request)
    item = CartItem.objects.filter(cart=cart, product=product, variant=variant).first()
    new_quantity = quantity + (item.quantity if item else 0)
    if variant and new_quantity > variant.stock_quantity:
        messages.error(request, f'Size {variant.size} hiện chỉ còn {variant.stock_quantity} sản phẩm.')
        return redirect('products:product_detail', slug=product.slug)
    if not variant:
        inventory = Inventory.objects.filter(product=product).first()
        if inventory and new_quantity > inventory.quantity:
            messages.error(request, f'"{product.name}" hiện chỉ còn {inventory.quantity} sản phẩm.')
            return redirect('products:product_detail', slug=product.slug)

    if item is None:
        item = CartItem(cart=cart, product=product, variant=variant)
    item.quantity = new_quantity
    item.save()

    size_message = f' (size {variant.size})' if variant else ''
    messages.success(request, f'Đã thêm "{product.name}"{size_message} vào giỏ hàng!')

    if request.headers.get('x-requested-with') == 'XMLHttpRequest':
        return JsonResponse({'success': True, 'total_items': cart.total_items})

    return redirect('cart:cart_detail')


def cart_remove(request, item_id):
    item = get_object_or_404(CartItem, pk=item_id)
    cart = get_or_create_cart(request)
    if item.cart == cart:
        item.delete()
        messages.success(request, 'Đã xóa sản phẩm khỏi giỏ hàng.')
    return redirect('cart:cart_detail')


def cart_update(request, item_id):
    item = get_object_or_404(CartItem, pk=item_id)
    cart = get_or_create_cart(request)
    if item.cart == cart:
        try:
            quantity = int(request.POST.get('quantity', 1))
        except (TypeError, ValueError):
            messages.error(request, 'Số lượng không hợp lệ.')
            return redirect('cart:cart_detail')

        if quantity > 0:
            if item.variant:
                if not item.variant.is_active or quantity > item.variant.stock_quantity:
                    messages.error(request, f'Size {item.variant.size} không đủ tồn kho cho số lượng đã chọn.')
                    return redirect('cart:cart_detail')
            elif item.product.variants.exists():
                messages.error(request, 'Sản phẩm cần chọn size. Hãy xóa sản phẩm này và chọn lại từ trang sản phẩm.')
                return redirect('cart:cart_detail')
            else:
                inventory = Inventory.objects.filter(product=item.product).first()
                if inventory and quantity > inventory.quantity:
                    messages.error(request, f'"{item.product.name}" hiện chỉ còn {inventory.quantity} sản phẩm.')
                    return redirect('cart:cart_detail')
            item.quantity = quantity
            item.save()
        else:
            item.delete()
    return redirect('cart:cart_detail')
