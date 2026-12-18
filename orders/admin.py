from django.contrib import admin
from .models import Order, OrderItem
from .services import restore_order_stock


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
        should_restore = False
        old_order = None
        if change:
            old_order = Order.objects.get(pk=obj.pk)
            should_restore = obj.status == 'cancelled' and old_order.status != 'cancelled'

        super().save_model(request, obj, form, change)

        if should_restore and old_order is not None:
            restore_order_stock(old_order)

    def get_readonly_fields(self, request, obj=None):
        readonly_fields = list(super().get_readonly_fields(request, obj))
        if obj and obj.status == 'cancelled':
            readonly_fields.append('status')
        return tuple(readonly_fields)
