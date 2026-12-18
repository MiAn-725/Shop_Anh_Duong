from django.db import models
from django.utils.text import slugify
from django.contrib.auth.models import User
import uuid


class Category(models.Model):
    """Danh mục sản phẩm trang sức"""
    name = models.CharField(max_length=100, unique=True, verbose_name='Tên danh mục')
    slug = models.SlugField(max_length=120, unique=True, blank=True)
    description = models.TextField(blank=True, verbose_name='Mô tả')
    image = models.ImageField(upload_to='categories/', blank=True, null=True, verbose_name='Hình ảnh')
    parent = models.ForeignKey(
        'self', on_delete=models.SET_NULL,
        null=True, blank=True, related_name='children',
        verbose_name='Danh mục cha'
    )
    is_active = models.BooleanField(default=True, verbose_name='Hiển thị')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = 'Danh mục'
        verbose_name_plural = 'Danh mục'

    def save(self, *args, **kwargs):
        if not self.slug:
            self.slug = slugify(self.name)
        super().save(*args, **kwargs)

    def __str__(self):
        return self.name


class Material(models.Model):
    """Chất liệu trang sức (vàng 18k, bạc 925, ...)"""
    name = models.CharField(max_length=100, unique=True, verbose_name='Chất liệu')
    description = models.TextField(blank=True)

    class Meta:
        verbose_name = 'Chất liệu'
        verbose_name_plural = 'Chất liệu'

    def __str__(self):
        return self.name


class Product(models.Model):
    """Sản phẩm trang sức"""
    STATUS_CHOICES = [
        ('active', 'Đang bán'),
        ('inactive', 'Ngừng bán'),
        ('out_of_stock', 'Hết hàng'),
    ]

    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    name = models.CharField(max_length=200, verbose_name='Tên sản phẩm')
    slug = models.SlugField(max_length=220, unique=True, blank=True)
    sku = models.CharField(max_length=50, unique=True, verbose_name='Mã sản phẩm')
    category = models.ForeignKey(Category, on_delete=models.SET_NULL, null=True, related_name='products', verbose_name='Danh mục')
    material = models.ForeignKey(Material, on_delete=models.SET_NULL, null=True, blank=True, related_name='products', verbose_name='Chất liệu')
    description = models.TextField(blank=True, verbose_name='Mô tả')
    price = models.DecimalField(max_digits=15, decimal_places=0, verbose_name='Giá bán (VNĐ)')
    sale_price = models.DecimalField(max_digits=15, decimal_places=0, null=True, blank=True, verbose_name='Giá khuyến mãi')
    weight = models.DecimalField(max_digits=8, decimal_places=2, null=True, blank=True, verbose_name='Trọng lượng (phân)')
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='active', verbose_name='Trạng thái')
    is_featured = models.BooleanField(default=False, verbose_name='Sản phẩm nổi bật')
    thumbnail = models.ImageField(upload_to='products/thumbnails/', blank=True, null=True, verbose_name='Ảnh đại diện')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        verbose_name = 'Sản phẩm'
        verbose_name_plural = 'Sản phẩm'
        ordering = ['-created_at']

    def save(self, *args, **kwargs):
        if not self.slug:
            self.slug = slugify(self.name)
        super().save(*args, **kwargs)

    @property
    def current_price(self):
        """Giá hiện tại (ưu tiên giá khuyến mãi)"""
        return self.sale_price if self.sale_price else self.price

    @property
    def discount_percent(self):
        if self.sale_price and self.price > 0:
            return int((1 - self.sale_price / self.price) * 100)
        return 0

    def __str__(self):
        return self.name


class ProductVariant(models.Model):
    """A sellable product option, such as a ring size, with its own stock."""
    product = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='variants')
    size = models.CharField(max_length=30, verbose_name='Size')
    stock_quantity = models.PositiveIntegerField(default=0, verbose_name='Số lượng tồn')
    is_active = models.BooleanField(default=True, verbose_name='Đang bán')

    class Meta:
        verbose_name = 'Size sản phẩm'
        verbose_name_plural = 'Size sản phẩm'
        ordering = ['size']
        constraints = [
            models.UniqueConstraint(fields=['product', 'size'], name='unique_product_size'),
        ]

    def __str__(self):
        return f"{self.product.name} - {self.size}"


class ProductImage(models.Model):
    """Ảnh chi tiết của sản phẩm"""
    product = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='images')
    image = models.ImageField(upload_to='products/images/', verbose_name='Hình ảnh')
    alt_text = models.CharField(max_length=200, blank=True, verbose_name='Mô tả ảnh')
    is_primary = models.BooleanField(default=False, verbose_name='Ảnh chính')
    order = models.PositiveIntegerField(default=0, verbose_name='Thứ tự')

    class Meta:
        verbose_name = 'Hình ảnh sản phẩm'
        verbose_name_plural = 'Hình ảnh sản phẩm'
        ordering = ['order']

    def __str__(self):
        return f"Ảnh {self.order} của {self.product.name}"


class ProductReview(models.Model):
    """Đánh giá sản phẩm từ khách hàng"""
    RATING_CHOICES = [(i, f"{i} sao") for i in range(1, 6)]

    product = models.ForeignKey(Product, on_delete=models.CASCADE, related_name='reviews')
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    rating = models.PositiveSmallIntegerField(choices=RATING_CHOICES, verbose_name='Đánh giá')
    comment = models.TextField(blank=True, verbose_name='Nhận xét')
    is_verified_purchase = models.BooleanField(default=False, verbose_name='Đã mua hàng')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = 'Đánh giá'
        verbose_name_plural = 'Đánh giá'
        unique_together = ('product', 'user')
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.user.username} - {self.product.name} ({self.rating}★)"
