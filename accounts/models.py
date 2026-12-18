from django.db import models
from django.contrib.auth.models import User


class UserProfile(models.Model):
    """Mở rộng thông tin người dùng"""
    GENDER_CHOICES = [
        ('M', 'Nam'),
        ('F', 'Nữ'),
        ('O', 'Khác'),
    ]

    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='profile')
    phone = models.CharField(max_length=15, blank=True, null=True, verbose_name='Số điện thoại')
    gender = models.CharField(max_length=1, choices=GENDER_CHOICES, blank=True, null=True, verbose_name='Giới tính')
    date_of_birth = models.DateField(blank=True, null=True, verbose_name='Ngày sinh')
    avatar = models.ImageField(upload_to='avatars/', blank=True, null=True, verbose_name='Ảnh đại diện')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        verbose_name = 'Hồ sơ người dùng'
        verbose_name_plural = 'Hồ sơ người dùng'

    def __str__(self):
        return f"Profile của {self.user.username}"


class Address(models.Model):
    """Địa chỉ giao hàng của khách"""
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='addresses')
    full_name = models.CharField(max_length=100, verbose_name='Họ và tên')
    phone = models.CharField(max_length=15, verbose_name='Số điện thoại')
    province = models.CharField(max_length=100, verbose_name='Tỉnh/Thành phố')
    district = models.CharField(max_length=100, verbose_name='Quận/Huyện')
    ward = models.CharField(max_length=100, verbose_name='Phường/Xã')
    street = models.TextField(verbose_name='Địa chỉ cụ thể')
    is_default = models.BooleanField(default=False, verbose_name='Địa chỉ mặc định')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = 'Địa chỉ'
        verbose_name_plural = 'Địa chỉ'

    def __str__(self):
        return f"{self.full_name} - {self.street}, {self.ward}, {self.district}, {self.province}"
