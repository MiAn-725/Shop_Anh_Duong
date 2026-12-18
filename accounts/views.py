from django.shortcuts import render, redirect
from django.contrib.auth import login, logout, authenticate
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import AuthenticationForm
from django.contrib.auth.models import User
from django.contrib import messages
from django import forms
from .models import UserProfile, Address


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

# ---- Views ----

def register(request):
    if request.user.is_authenticated:
        return redirect('products:home')

    if request.method == 'POST':
        form = RegisterForm(request.POST)
        if form.is_valid():
            user = form.save(commit=False)
            user.set_password(form.cleaned_data['password'])
            user.save()
            # Tạo profile kèm theo
            UserProfile.objects.create(
                user=user,
                phone=form.cleaned_data.get('phone', '')
            )
            login(request, user)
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
            user = form.get_user()
            login(request, user)
            messages.success(request, f'Chào mừng trở lại, {user.first_name or user.username}!')
            next_url = request.GET.get('next', 'products:home')
            return redirect(next_url)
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
    addresses = request.user.addresses.all()
    return render(request, 'accounts/profile.html', {
        'profile': profile,
        'addresses': addresses,
    })


@login_required
def edit_profile(request):
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    if request.method == 'POST':
        form = ProfileForm(request.POST, request.FILES, instance=profile)
        if form.is_valid():
            form.save()
            # Cập nhật tên
            request.user.first_name = request.POST.get('first_name', '')
            request.user.last_name = request.POST.get('last_name', '')
            request.user.email = request.POST.get('email', '')
            request.user.save()
            messages.success(request, 'Cập nhật hồ sơ thành công!')
            return redirect('accounts:profile')
    else:
        form = ProfileForm(instance=profile)

    return render(request, 'accounts/edit_profile.html', {'form': form})


@login_required
def my_orders(request):
    orders = request.user.orders.all().prefetch_related('items').order_by('-created_at')
    return render(request, 'accounts/my_orders.html', {'orders': orders})
