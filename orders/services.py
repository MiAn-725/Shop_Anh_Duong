from decimal import Decimal

from django.db.models import F
from django.utils import timezone

from inventory.models import Inventory
from products.models import ProductVariant
from promotions.models import Coupon

FREE_SHIPPING_THRESHOLD = Decimal('500000')
STANDARD_SHIPPING_FEE = Decimal('30000')


def calculate_shipping_fee(subtotal):
    """Return 0 for empty orders or orders >= 500,000 VND, otherwise 30,000 VND."""
    amount = Decimal(subtotal or 0)
    if amount <= 0 or amount >= FREE_SHIPPING_THRESHOLD:
        return Decimal('0')
    return STANDARD_SHIPPING_FEE


def restore_order_stock(order):
    """Restore variant and non-variant inventory quantities for a cancelled order."""
    items_to_restore = list(
        order.items.filter(variant__isnull=False).values_list('variant_id', 'quantity')
    )
    inventory_items_to_restore = list(
        order.items.filter(
            variant__isnull=True,
            product__isnull=False,
        ).values_list('product_id', 'quantity')
    )

    for variant_id, quantity in items_to_restore:
        ProductVariant.objects.filter(pk=variant_id).update(
            stock_quantity=F('stock_quantity') + quantity
        )

    for product_id, quantity in inventory_items_to_restore:
        Inventory.objects.filter(product_id=product_id).update(
            quantity=F('quantity') + quantity,
            updated_at=timezone.now(),
        )


def evaluate_coupon(code, items, subtotal, lock_for_update=False):
    """Validate a coupon code against the current cart items and return (coupon, discount, error)."""
    normalized_code = (code or '').strip()
    if not normalized_code:
        return None, Decimal('0'), None

    qs = Coupon.objects.all()
    if lock_for_update:
        qs = qs.select_for_update()

    coupon = qs.filter(code__iexact=normalized_code).first()
    if not coupon:
        return None, Decimal('0'), 'Mã giảm giá không tồn tại.'

    if not coupon.is_valid:
        return None, Decimal('0'), 'Mã giảm giá đã hết hạn hoặc hết lượt sử dụng.'

    subtotal_decimal = Decimal(subtotal or 0)
    if subtotal_decimal < coupon.min_order_amount:
        min_formatted = f'{int(coupon.min_order_amount):,}'.replace(',', '.')
        return (
            None,
            Decimal('0'),
            f'Đơn hàng tối thiểu {min_formatted}đ để sử dụng mã {coupon.code}.',
        )

    applicable_product_ids = set(coupon.applicable_products.values_list('id', flat=True))
    applicable_category_ids = set(coupon.applicable_categories.values_list('id', flat=True))

    if applicable_product_ids or applicable_category_ids:
        eligible_subtotal = sum(
            Decimal(item.subtotal)
            for item in items
            if item.product_id in applicable_product_ids
            or item.product.category_id in applicable_category_ids
        )
        if eligible_subtotal <= 0:
            return (
                None,
                Decimal('0'),
                f'Mã {coupon.code} không áp dụng cho các sản phẩm trong giỏ hàng.',
            )
    else:
        eligible_subtotal = subtotal_decimal

    if coupon.discount_type == 'percent':
        raw_discount = eligible_subtotal * coupon.discount_value / Decimal('100')
        if coupon.max_discount_amount:
            raw_discount = min(raw_discount, coupon.max_discount_amount)
    else:
        raw_discount = coupon.discount_value

    discount_amount = Decimal(int(round(min(raw_discount, eligible_subtotal))))
    return coupon, discount_amount, None
