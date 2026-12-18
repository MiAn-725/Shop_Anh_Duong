from django.db import models
from products.models import Product
from django.contrib.auth.models import User


class Inventory(models.Model):
    """Stock for products that do not use size/product variants."""
    product = models.OneToOneField(Product, on_delete=models.CASCADE, related_name='inventory')
    quantity = models.IntegerField(default=0, verbose_name='Số lượng tồn kho')
    low_stock_threshold = models.IntegerField(default=5, verbose_name='Ngưỡng cảnh báo hết hàng')
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        verbose_name = 'Tồn kho'
        verbose_name_plural = 'Tồn kho'

    @property
    def is_low_stock(self):
        return self.quantity <= self.low_stock_threshold

    @property
    def is_out_of_stock(self):
        return self.quantity <= 0

    def __str__(self):
        return f"{self.product.name} - Tồn: {self.quantity}"


class StockTransaction(models.Model):
    """Lịch sử nhập/xuất kho"""
    TRANSACTION_TYPE = [
        ('import', 'Nhập kho'),
        ('export', 'Xuất kho (bán hàng)'),
        ('return', 'Nhập kho (trả hàng)'),
        ('adjustment', 'Điều chỉnh'),
    ]

    inventory = models.ForeignKey(Inventory, on_delete=models.CASCADE, related_name='transactions')
    transaction_type = models.CharField(max_length=20, choices=TRANSACTION_TYPE, verbose_name='Loại giao dịch')
    quantity = models.IntegerField(verbose_name='Số lượng (+ nhập / - xuất)')
    note = models.TextField(blank=True, verbose_name='Ghi chú')
    created_by = models.ForeignKey(User, on_delete=models.SET_NULL, null=True, verbose_name='Người thực hiện')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = 'Giao dịch kho'
        verbose_name_plural = 'Giao dịch kho'
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.get_transaction_type_display()} - {self.inventory.product.name} ({self.quantity})"
