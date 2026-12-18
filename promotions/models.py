from django.db import models
from django.utils import timezone
from products.models import Product, Category


class Coupon(models.Model):
    """Mã giảm giá"""
    DISCOUNT_TYPE_CHOICES = [
        ('percent', 'Phần trăm (%)'),
        ('fixed', 'Số tiền cố định (VNĐ)'),
    ]

    code = models.CharField(max_length=50, unique=True, verbose_name='Mã coupon')
    description = models.TextField(blank=True, verbose_name='Mô tả')
    discount_type = models.CharField(max_length=10, choices=DISCOUNT_TYPE_CHOICES, default='percent', verbose_name='Loại giảm giá')
    discount_value = models.DecimalField(max_digits=10, decimal_places=2, verbose_name='Giá trị giảm')
    min_order_amount = models.DecimalField(max_digits=15, decimal_places=0, default=0, verbose_name='Đơn hàng tối thiểu (VNĐ)')
    max_discount_amount = models.DecimalField(max_digits=15, decimal_places=0, null=True, blank=True, verbose_name='Giảm tối đa (VNĐ)')
    usage_limit = models.IntegerField(null=True, blank=True, verbose_name='Giới hạn lượt dùng')
    used_count = models.IntegerField(default=0, verbose_name='Đã dùng')
    start_date = models.DateTimeField(verbose_name='Ngày bắt đầu')
    end_date = models.DateTimeField(verbose_name='Ngày kết thúc')
    is_active = models.BooleanField(default=True, verbose_name='Kích hoạt')

    # Áp dụng cho sản phẩm/danh mục cụ thể (nếu rỗng = áp dụng toàn bộ)
    applicable_products = models.ManyToManyField(Product, blank=True, verbose_name='Sản phẩm áp dụng')
    applicable_categories = models.ManyToManyField(Category, blank=True, verbose_name='Danh mục áp dụng')

    class Meta:
        verbose_name = 'Mã giảm giá'
        verbose_name_plural = 'Mã giảm giá'

    @property
    def is_valid(self):
        now = timezone.now()
        if not self.is_active:
            return False
        if now < self.start_date or now > self.end_date:
            return False
        if self.usage_limit and self.used_count >= self.usage_limit:
            return False
        return True

    def calculate_discount(self, order_amount):
        """Tính số tiền giảm giá"""
        if order_amount < self.min_order_amount:
            return 0
        if self.discount_type == 'percent':
            discount = order_amount * self.discount_value / 100
            if self.max_discount_amount:
                discount = min(discount, self.max_discount_amount)
        else:
            discount = self.discount_value
        return min(discount, order_amount)

    def __str__(self):
        return f"{self.code} - {self.get_discount_type_display()} {self.discount_value}"


class Banner(models.Model):
    """Banner quảng cáo trên trang chủ"""
    title = models.CharField(max_length=200, verbose_name='Tên banner')
    image = models.ImageField(upload_to='banners/', verbose_name='Hình ảnh')
    link = models.URLField(blank=True, verbose_name='Đường dẫn khi click')
    description = models.TextField(blank=True)
    is_active = models.BooleanField(default=True, verbose_name='Hiển thị')
    order = models.PositiveIntegerField(default=0, verbose_name='Thứ tự')
    start_date = models.DateField(null=True, blank=True)
    end_date = models.DateField(null=True, blank=True)

    class Meta:
        verbose_name = 'Banner'
        verbose_name_plural = 'Banner'
        ordering = ['order']

    def __str__(self):
        return self.title
