from django.contrib import admin
from django.contrib.admin.widgets import AdminFileWidget
from django.db import models
from django.forms.widgets import CheckboxInput, ClearableFileInput
from .models import Category, Material, Product, ProductImage, ProductReview, ProductVariant


class SmartAdminFileWidget(AdminFileWidget):
    """Allow checking 'Clear' and uploading a new file simultaneously to replace it."""

    def value_from_datadict(self, data, files, name):
        upload = super(ClearableFileInput, self).value_from_datadict(data, files, name)
        if not self.is_required and CheckboxInput().value_from_datadict(
            data, files, self.clear_checkbox_name(name)
        ):
            if upload:
                return upload
            return False
        return upload


class ProductImageInline(admin.TabularInline):
    model = ProductImage
    extra = 3
    formfield_overrides = {
        models.ImageField: {'widget': SmartAdminFileWidget},
    }


class ProductVariantInline(admin.TabularInline):
    model = ProductVariant
    extra = 1


@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('name', 'parent', 'is_active', 'created_at')
    list_filter = ('is_active', 'parent')
    search_fields = ('name',)
    prepopulated_fields = {'slug': ('name',)}
    formfield_overrides = {
        models.ImageField: {'widget': SmartAdminFileWidget},
    }

    def save_model(self, request, obj, form, change):
        old_image = None
        if change and 'image' in form.changed_data:
            old_obj = Category.objects.filter(pk=obj.pk).first()
            if old_obj and old_obj.image:
                old_image = old_obj.image

        super().save_model(request, obj, form, change)

        if old_image and old_image.name != getattr(obj.image, 'name', None):
            if not Category.objects.filter(image=old_image.name).exists():
                old_image.delete(save=False)


@admin.register(Material)
class MaterialAdmin(admin.ModelAdmin):
    list_display = ('name',)
    search_fields = ('name',)


@admin.register(Product)
class ProductAdmin(admin.ModelAdmin):
    list_display = ('name', 'sku', 'category', 'material', 'price', 'sale_price', 'status', 'is_featured', 'created_at')
    list_filter = ('status', 'is_featured', 'category', 'material')
    search_fields = ('name', 'sku')
    prepopulated_fields = {'slug': ('name',)}
    inlines = [ProductImageInline, ProductVariantInline]
    list_editable = ('status', 'is_featured')
    formfield_overrides = {
        models.ImageField: {'widget': SmartAdminFileWidget},
    }


@admin.register(ProductReview)
class ProductReviewAdmin(admin.ModelAdmin):
    list_display = ('product', 'user', 'rating', 'is_verified_purchase', 'created_at')
    list_filter = ('rating', 'is_verified_purchase')
    search_fields = ('product__name', 'user__username')
