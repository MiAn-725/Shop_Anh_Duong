from django.db import models
from django.contrib.auth.models import User
from products.models import Product, ProductVariant
import uuid


class Order(models.Model):
    """Đơn hàng"""
    STATUS_CHOICES = [
        ('pending', 'Chờ xác nhận'),
        ('confirmed', 'Đã xác nhận'),
        ('processing', 'Đang xử lý'),
        ('shipping', 'Đang giao hàng'),
        ('delivered', 'Đã giao hàng'),
        ('cancelled', 'Đã hủy'),
        ('refunded', 'Đã hoàn tiền'),
    ]

    PAYMENT_METHOD_CHOICES = [
        ('cod', 'Thanh toán khi nhận hàng'),
        ('bank_transfer', 'Chuyển khoản ngân hàng'),
        ('momo', 'Ví MoMo'),
        ('vnpay', 'VNPay'),
    ]

    PAYMENT_STATUS_CHOICES = [
        ('unpaid', 'Chưa thanh toán'),
        ('paid', 'Đã thanh toán'),
        ('refunded', 'Đã hoàn tiền'),
    ]

    id = models.UUIDField(primary_key=True, default=uuid.uuid4, editable=False)
    order_code = models.CharField(max_length=20, unique=True, verbose_name='Mã đơn hàng')
    user = models.ForeignKey(User, on_delete=models.SET_NULL, null=True, blank=True, related_name='orders')

    # Thông tin giao hàng
    recipient_name = models.CharField(max_length=100, verbose_name='Người nhận')
    recipient_phone = models.CharField(max_length=15, verbose_name='Số điện thoại')
    shipping_address = models.TextField(verbose_name='Địa chỉ giao hàng')

    # Thanh toán
    payment_method = models.CharField(max_length=20, choices=PAYMENT_METHOD_CHOICES, default='cod', verbose_name='Phương thức thanh toán')
    payment_status = models.CharField(max_length=20, choices=PAYMENT_STATUS_CHOICES, default='unpaid', verbose_name='Trạng thái thanh toán')

    # Tiền
    subtotal = models.DecimalField(max_digits=15, decimal_places=0, verbose_name='Tổng tiền hàng')
    shipping_fee = models.DecimalField(max_digits=10, decimal_places=0, default=0, verbose_name='Phí vận chuyển')
    discount_amount = models.DecimalField(max_digits=15, decimal_places=0, default=0, verbose_name='Giảm giá')
    total_amount = models.DecimalField(max_digits=15, decimal_places=0, verbose_name='Tổng thanh toán')

    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='pending', verbose_name='Trạng thái đơn hàng')
    note = models.TextField(blank=True, verbose_name='Ghi chú')
    coupon_code = models.CharField(max_length=50, blank=True, null=True, verbose_name='Mã giảm giá đã dùng')

    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        verbose_name = 'Đơn hàng'
        verbose_name_plural = 'Đơn hàng'
        ordering = ['-created_at']

    def __str__(self):
        return f"Đơn hàng #{self.order_code}"


class OrderItem(models.Model):
    """Chi tiết sản phẩm trong đơn hàng"""
    order = models.ForeignKey(Order, on_delete=models.CASCADE, related_name='items')
    product = models.ForeignKey(Product, on_delete=models.SET_NULL, null=True)
    variant = models.ForeignKey(ProductVariant, on_delete=models.SET_NULL, null=True, blank=True, related_name='order_items')
    product_name = models.CharField(max_length=200, verbose_name='Tên sản phẩm (snapshot)')
    product_sku = models.CharField(max_length=50, verbose_name='SKU (snapshot)')
    variant_size = models.CharField(max_length=30, blank=True, verbose_name='Size (snapshot)')
    quantity = models.PositiveIntegerField(verbose_name='Số lượng')
    unit_price = models.DecimalField(max_digits=15, decimal_places=0, verbose_name='Đơn giá')
    subtotal = models.DecimalField(max_digits=15, decimal_places=0, verbose_name='Thành tiền')

    class Meta:
        verbose_name = 'Chi tiết đơn hàng'
        verbose_name_plural = 'Chi tiết đơn hàng'

    def __str__(self):
        return f"{self.quantity}x {self.product_name} (#{self.order.order_code})"
