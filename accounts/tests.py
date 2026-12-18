from django.contrib.auth.models import User
from django.test import TestCase
from django.urls import reverse

from .models import Address


class AccountProfileAndAddressTests(TestCase):
    def setUp(self):
        self.user = User.objects.create_user(
            username='member1',
            email='member1@example.com',
            password='strong-password-123',
        )
        self.other_user = User.objects.create_user(
            username='member2',
            email='taken@example.com',
            password='strong-password-123',
        )

    def test_edit_profile_rejects_duplicate_email(self):
        self.client.force_login(self.user)
        response = self.client.post(
            reverse('accounts:edit_profile'),
            {
                'last_name': 'Nguyen',
                'first_name': 'An',
                'email': 'taken@example.com',
            },
        )
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'Email này đã được sử dụng bởi tài khoản khác!')
        self.user.refresh_from_db()
        self.assertEqual(self.user.email, 'member1@example.com')

    def test_address_book_add_and_default_switching(self):
        self.client.force_login(self.user)
        self.client.post(
            reverse('accounts:address_list'),
            {
                'full_name': 'Nguyen An',
                'phone': '0912345678',
                'province': 'Ha Noi',
                'district': 'Thanh Xuan',
                'ward': 'Thanh Xuan Trung',
                'street': '498 Nguyen Trai',
                'is_default': False,
            },
        )
        first = Address.objects.get(user=self.user)
        self.assertTrue(first.is_default)

        self.client.post(
            reverse('accounts:address_list'),
            {
                'full_name': 'Nguyen An 2',
                'phone': '0987654321',
                'province': 'Ha Noi',
                'district': 'Cau Giay',
                'ward': 'Dich Vong',
                'street': '100 Xuan Thuy',
                'is_default': True,
            },
        )
        first.refresh_from_db()
        self.assertFalse(first.is_default)
        self.assertEqual(Address.objects.filter(user=self.user, is_default=True).count(), 1)

    def test_login_ignores_external_next_url(self):
        response = self.client.post(
            reverse('accounts:login') + '?next=https://evil.example.com',
            {'username': 'member1', 'password': 'strong-password-123'},
        )
        self.assertRedirects(response, reverse('products:home'))
