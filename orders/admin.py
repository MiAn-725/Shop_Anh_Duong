from django.contrib import admin
from django.db.models import F
from django.utils import timezone
from inventory.models import Inventory
from products.models import ProductVariant
from .models import Order, OrderItem


class OrderItemInline(admin.TabularInline):
    model = OrderItem
    extra = 0
    readonly_fields = ('product_name', 'product_sku', 'variant_size', 'unit_price', 'subtotal')


@admin.register(Order)
class OrderAdmin(admin.ModelAdmin):
    list_display = ('order_code', 'user', 'recipient_name', 'recipient_phone', 'total_amount', 'status', 'payment_status', 'created_at')
    list_filter = ('status', 'payment_method', 'payment_status')
    search_fields = ('order_code', 'recipient_name', 'recipient_phone', 'user__username')
    list_editable = ('payment_status',)
    readonly_fields = ('id', 'order_code', 'created_at', 'updated_at')
    inlines = [OrderItemInline]
    ordering = ['-created_at']

    def save_model(self, request, obj, form, change):
        was_cancelled = False
        items_to_restore = []
        inventory_items_to_restore = []
        if change:
            old_order = Order.objects.get(pk=obj.pk)
            was_cancelled = old_order.status == 'cancelled'
            if obj.status == 'cancelled' and not was_cancelled:
                items_to_restore = list(
                    old_order.items.filter(variant__isnull=False).values_list('variant_id', 'quantity')
                )
                inventory_items_to_restore = list(
                    old_order.items.filter(
                        variant__isnull=True,
                        product__isnull=False,
                    ).values_list('product_id', 'quantity')
                )

        super().save_model(request, obj, form, change)

        for variant_id, quantity in items_to_restore:
            ProductVariant.objects.filter(pk=variant_id).update(
                stock_quantity=F('stock_quantity') + quantity
            )

        for product_id, quantity in inventory_items_to_restore:
            Inventory.objects.filter(product_id=product_id).update(
                quantity=F('quantity') + quantity,
                updated_at=timezone.now(),
            )

    def get_readonly_fields(self, request, obj=None):
        readonly_fields = list(super().get_readonly_fields(request, obj))
        if obj and obj.status == 'cancelled':
            readonly_fields.append('status')
        return tuple(readonly_fields)
