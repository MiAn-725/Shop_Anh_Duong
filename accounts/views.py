import re

from django import forms
from django.contrib import messages
from django.contrib.auth import login, logout
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import AuthenticationForm
from django.contrib.auth.models import User
from django.db import transaction
from django.shortcuts import get_object_or_404, redirect, render
from django.utils.http import url_has_allowed_host_and_scheme
from django.views.decorators.http import require_POST

from cart.views import merge_session_cart_to_user
from .models import Address, UserProfile


# ---- Forms ----

class RegisterForm(forms.ModelForm):
    password = forms.CharField(widget=forms.PasswordInput, label='Mật khẩu')
    password2 = forms.CharField(widget=forms.PasswordInput, label='Nhập lại mật khẩu')
    phone = forms.CharField(max_length=15, label='Số điện thoại', required=False)

    # Thứ tự hiển thị: Họ, Tên cạnh nhau trước, rồi các ô còn lại
    field_order = ['last_name', 'first_name', 'username', 'email',
                   'phone', 'password', 'password2']

    class Meta:
        model = User
        fields = ('username', 'email', 'first_name', 'last_name')
        labels = {
            'username': 'Tên đăng nhập',
            'email': 'Email',
            'first_name': 'Tên',
            'last_name': 'Họ',
        }
        help_texts = {'username': ''}  # bỏ dòng gợi ý tiếng Anh dài của Django

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['email'].required = True   # xem lưu ý bên dưới
        placeholders = {
            'last_name': 'Nguyễn',
            'first_name': 'Văn A',
            'username': 'Tên đăng nhập',
            'email': 'email@example.com',
            'phone': '09xx xxx xxx',
            'password': 'Tối thiểu 8 ký tự',
            'password2': 'Nhập lại mật khẩu',
        }
        for name, field in self.fields.items():
            field.widget.attrs['class'] = 'form-control'
            field.widget.attrs['placeholder'] = placeholders.get(name, '')
        self.fields['username'].widget.attrs['autocomplete'] = 'off'
        self.fields['password'].widget.attrs['autocomplete'] = 'new-password'
        self.fields['password2'].widget.attrs['autocomplete'] = 'new-password'

    def clean_password2(self):
        p1 = self.cleaned_data.get('password')
        p2 = self.cleaned_data.get('password2')
        if p1 and p2 and p1 != p2:
            raise forms.ValidationError('Mật khẩu không khớp!')
        return p2

    def clean_email(self):
        email = self.cleaned_data.get('email')
        if User.objects.filter(email__iexact=email).exists():
            raise forms.ValidationError('Email này đã được sử dụng!')
        return email


class ProfileForm(forms.ModelForm):
    class Meta:
        model = UserProfile
        fields = ('phone', 'gender', 'date_of_birth', 'avatar')
        widgets = {
            'phone': forms.TextInput(attrs={'placeholder': '09xx xxx xxx'}),
            'gender': forms.Select(attrs={'class': 'form-select'}),
            'date_of_birth': forms.DateInput(attrs={'type': 'date'}, format='%Y-%m-%d'),
            'avatar': forms.FileInput(attrs={'accept': 'image/*'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for name, field in self.fields.items():
            if name != 'gender':
                field.widget.attrs['class'] = 'form-control'
        self.fields['gender'].choices = [('', 'Chọn giới tính')] + list(UserProfile.GENDER_CHOICES)


class UserEditForm(forms.ModelForm):
    class Meta:
        model = User
        fields = ('last_name', 'first_name', 'email')
        labels = {
            'last_name': 'Họ',
            'first_name': 'Tên',
            'email': 'Email',
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.fields['email'].required = True
        for field in self.fields.values():
            field.widget.attrs['class'] = 'form-control'

    def clean_email(self):
        email = self.cleaned_data.get('email', '').strip()
        if User.objects.filter(email__iexact=email).exclude(pk=self.instance.pk).exists():
            raise forms.ValidationError('Email này đã được sử dụng bởi tài khoản khác!')
        return email


class AddressForm(forms.ModelForm):
    class Meta:
        model = Address
        fields = ('full_name', 'phone', 'province', 'district', 'ward', 'street', 'is_default')
        labels = {
            'full_name': 'Họ và tên người nhận',
            'phone': 'Số điện thoại',
            'province': 'Tỉnh/Thành phố',
            'district': 'Quận/Huyện',
            'ward': 'Phường/Xã',
            'street': 'Địa chỉ cụ thể',
            'is_default': 'Đặt làm địa chỉ mặc định',
        }
        widgets = {
            'street': forms.Textarea(attrs={'rows': 2, 'placeholder': 'Số nhà, tên đường...'}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for name, field in self.fields.items():
            if name == 'is_default':
                field.widget.attrs['class'] = 'form-check-input'
            else:
                field.widget.attrs['class'] = 'form-control'

    def clean_phone(self):
        phone = re.sub(r'[\s()-]', '', self.cleaned_data['phone'])
        if not re.fullmatch(r'(?:\+?84|0)\d{8,10}', phone):
            raise forms.ValidationError(
                'Số điện thoại không hợp lệ. Hãy nhập số Việt Nam, ví dụ 0912345678.'
            )
        return phone

# ---- Views ----

def register(request):
    if request.user.is_authenticated:
        return redirect('products:home')

    if request.method == 'POST':
        form = RegisterForm(request.POST)
        if form.is_valid():
            old_session_key = request.session.session_key
            user = form.save(commit=False)
            user.set_password(form.cleaned_data['password'])
            user.save()
            # Tạo profile kèm theo
            UserProfile.objects.create(
                user=user,
                phone=form.cleaned_data.get('phone', '')
            )
            login(request, user)
            merge_session_cart_to_user(old_session_key, user)
            messages.success(request, f'Chào mừng {user.first_name or user.username}! Đăng ký thành công.')
            return redirect('products:home')
    else:
        form = RegisterForm()

    return render(request, 'accounts/register.html', {'form': form})


def login_view(request):
    if request.user.is_authenticated:
        return redirect('products:home')

    if request.method == 'POST':
        form = AuthenticationForm(request, data=request.POST)
        if form.is_valid():
            old_session_key = request.session.session_key
            user = form.get_user()
            login(request, user)
            merge_session_cart_to_user(old_session_key, user)
            messages.success(request, f'Chào mừng trở lại, {user.first_name or user.username}!')
            next_url = request.POST.get('next') or request.GET.get('next') or ''
            if next_url and url_has_allowed_host_and_scheme(
                next_url,
                allowed_hosts={request.get_host()},
                require_https=request.is_secure(),
            ):
                return redirect(next_url)
            return redirect('products:home')
        else:
            messages.error(request, 'Tên đăng nhập hoặc mật khẩu không đúng!')
    else:
        form = AuthenticationForm()

    return render(request, 'accounts/login.html', {'form': form})


def logout_view(request):
    logout(request)
    messages.info(request, 'Bạn đã đăng xuất thành công.')
    return redirect('products:home')


@login_required
def profile(request):
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    addresses = request.user.addresses.all().order_by('-is_default', '-created_at')
    return render(request, 'accounts/profile.html', {
        'profile': profile,
        'addresses': addresses,
    })


@login_required
def edit_profile(request):
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    if request.method == 'POST':
        user_form = UserEditForm(request.POST, instance=request.user)
        form = ProfileForm(request.POST, request.FILES, instance=profile)
        if user_form.is_valid() and form.is_valid():
            user_form.save()
            form.save()
            messages.success(request, 'Cập nhật hồ sơ thành công!')
            return redirect('accounts:profile')
    else:
        user_form = UserEditForm(instance=request.user)
        form = ProfileForm(instance=profile)

    return render(request, 'accounts/edit_profile.html', {
        'form': form,
        'user_form': user_form,
    })


@login_required
@transaction.atomic
def address_list(request):
    if request.method == 'POST':
        form = AddressForm(request.POST)
        if form.is_valid():
            address = form.save(commit=False)
            address.user = request.user
            if address.is_default or not request.user.addresses.exists():
                request.user.addresses.update(is_default=False)
                address.is_default = True
            address.save()
            messages.success(request, 'Đã thêm địa chỉ giao hàng mới.')
            return redirect('accounts:address_list')
    else:
        form = AddressForm(initial={'full_name': request.user.get_full_name()})

    addresses = request.user.addresses.all().order_by('-is_default', '-created_at')
    return render(request, 'accounts/addresses.html', {
        'addresses': addresses,
        'form': form,
    })


@login_required
@require_POST
@transaction.atomic
def address_set_default(request, address_id):
    address = get_object_or_404(Address, pk=address_id, user=request.user)
    request.user.addresses.update(is_default=False)
    address.is_default = True
    address.save(update_fields=['is_default'])
    messages.success(request, 'Đã cập nhật địa chỉ mặc định.')
    return redirect('accounts:address_list')


@login_required
@require_POST
def address_delete(request, address_id):
    address = get_object_or_404(Address, pk=address_id, user=request.user)
    was_default = address.is_default
    address.delete()
    if was_default:
        next_addr = request.user.addresses.order_by('-created_at').first()
        if next_addr:
            next_addr.is_default = True
            next_addr.save(update_fields=['is_default'])
    messages.success(request, 'Đã xóa địa chỉ.')
    return redirect('accounts:address_list')


@login_required
def my_orders(request):
    orders = request.user.orders.all().prefetch_related('items').order_by('-created_at')
    return render(request, 'accounts/my_orders.html', {'orders': orders})
