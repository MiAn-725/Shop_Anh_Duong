import re

from django import forms


class OrderPlacementForm(forms.Form):
    recipient_name = forms.CharField(max_length=100, label='Người nhận')
    recipient_phone = forms.CharField(max_length=15, label='Số điện thoại')
    shipping_address = forms.CharField(
        max_length=500,
        label='Địa chỉ giao hàng',
        widget=forms.Textarea(attrs={'rows': 3}),
    )
    payment_method = forms.ChoiceField(
        choices=[
            ('cod', 'Thanh toán khi nhận hàng (COD)'),
            ('bank_transfer', 'Chuyển khoản ngân hàng (xác nhận thủ công)'),
        ],
        initial='cod',
        label='Phương thức thanh toán',
    )
    note = forms.CharField(
        required=False,
        label='Ghi chú đơn hàng',
        widget=forms.Textarea(attrs={'rows': 2}),
    )
    coupon_code = forms.CharField(
        required=False,
        max_length=50,
        label='Mã giảm giá',
    )

    def clean_coupon_code(self):
        return self.cleaned_data.get('coupon_code', '').strip().upper()

    def clean_recipient_name(self):
        name = self.cleaned_data['recipient_name'].strip()
        if not name:
            raise forms.ValidationError('Vui lòng nhập tên người nhận.')
        return name

    def clean_recipient_phone(self):
        phone = re.sub(r'[\s()-]', '', self.cleaned_data['recipient_phone'])
        if not re.fullmatch(r'(?:\+?84|0)\d{8,10}', phone):
            raise forms.ValidationError(
                'Số điện thoại không hợp lệ. Hãy nhập số Việt Nam, ví dụ 0912345678.'
            )
        return phone

    def clean_shipping_address(self):
        address = self.cleaned_data['shipping_address'].strip()
        if not address:
            raise forms.ValidationError('Vui lòng nhập địa chỉ giao hàng.')
        return address
