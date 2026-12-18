from django.contrib import admin
from products.models import Product
from .models import Inventory, StockTransaction


class StockTransactionInline(admin.TabularInline):
    model = StockTransaction
    extra = 0
    readonly_fields = ('created_at', 'created_by')


@admin.register(Inventory)
class InventoryAdmin(admin.ModelAdmin):
    list_display = ('product', 'quantity', 'low_stock_threshold', 'is_low_stock', 'updated_at')
    search_fields = ('product__name', 'product__sku')
    list_filter = ('product__category',)
    inlines = [StockTransactionInline]

    def formfield_for_foreignkey(self, db_field, request, **kwargs):
        if db_field.name == 'product':
            kwargs['queryset'] = Product.objects.filter(variants__isnull=True)
        return super().formfield_for_foreignkey(db_field, request, **kwargs)

    @admin.display(boolean=True, description='Sắp hết hàng')
    def is_low_stock(self, obj):
        return obj.is_low_stock
