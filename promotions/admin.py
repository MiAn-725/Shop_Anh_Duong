from django.contrib import admin
from .models import Coupon, Banner


@admin.register(Coupon)
class CouponAdmin(admin.ModelAdmin):
    list_display = ('code', 'discount_type', 'discount_value', 'used_count', 'usage_limit', 'start_date', 'end_date', 'is_active', 'is_valid')
    list_filter = ('discount_type', 'is_active')
    search_fields = ('code',)
    list_editable = ('is_active',)

    @admin.display(boolean=True, description='Còn hiệu lực')
    def is_valid(self, obj):
        return obj.is_valid


@admin.register(Banner)
class BannerAdmin(admin.ModelAdmin):
    list_display = ('title', 'order', 'is_active', 'start_date', 'end_date')
    list_editable = ('order', 'is_active')
    list_filter = ('is_active',)
    search_fields = ('title',)
