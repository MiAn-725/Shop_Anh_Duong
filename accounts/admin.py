from django.contrib import admin
from .models import UserProfile, Address


@admin.register(UserProfile)
class UserProfileAdmin(admin.ModelAdmin):
    list_display = ('user', 'phone', 'gender', 'date_of_birth', 'created_at')
    search_fields = ('user__username', 'user__email', 'phone')
    list_filter = ('gender',)


@admin.register(Address)
class AddressAdmin(admin.ModelAdmin):
    list_display = ('user', 'full_name', 'phone', 'province', 'district', 'is_default')
    search_fields = ('user__username', 'full_name', 'phone')
    list_filter = ('province', 'is_default')
