import shutil
import tempfile

from django.contrib.auth.models import User
from django.core.files.uploadedfile import SimpleUploadedFile
from django.test import TestCase, override_settings
from django.urls import reverse

from .models import Banner

TINY_GIF = (
    b'GIF89a\x01\x00\x01\x00\x80\x00\x00\x00\x00\x00\xff\xff\xff!'
    b'\xf9\x04\x01\x00\x00\x00\x00,\x00\x00\x00\x00\x01\x00\x01'
    b'\x00\x00\x02\x02D\x01\x00;'
)


class BannerTests(TestCase):
    def setUp(self):
        self.media_dir = tempfile.mkdtemp()
        self.addCleanup(shutil.rmtree, self.media_dir, ignore_errors=True)
        self.media_override = override_settings(MEDIA_ROOT=self.media_dir)
        self.media_override.enable()
        self.addCleanup(self.media_override.disable)

    def _make_image(self, filename='banner.gif'):
        return SimpleUploadedFile(filename, TINY_GIF, content_type='image/gif')

    def test_banner_admin_uses_ten_banner_label(self):
        admin_user = User.objects.create_superuser(
            username='admin',
            email='admin@example.com',
            password='admin-password',
        )
        self.client.force_login(admin_user)
        Banner.objects.create(title='Banner Trang Chủ', image=self._make_image())

        self.assertEqual(Banner._meta.get_field('title').verbose_name, 'Tên banner')

        add_response = self.client.get(reverse('admin:promotions_banner_add'))
        self.assertContains(add_response, 'Tên banner')
        self.assertNotContains(add_response, 'Tiêu đề')

        list_response = self.client.get(reverse('admin:promotions_banner_changelist'))
        self.assertContains(list_response, 'Tên banner')
        self.assertContains(list_response, 'Banner Trang Chủ')

    def test_home_banner_does_not_display_title(self):
        banner = Banner.objects.create(
            title='Banner Nội Bộ 01',
            image=self._make_image('hero.gif'),
        )

        response = self.client.get(reverse('products:home'))

        self.assertContains(response, banner.image.url)
        self.assertNotContains(response, 'Banner Nội Bộ 01')
        self.assertNotContains(response, 'Khám phá ngay')
        self.assertNotContains(response, 'class="hero-content text-white"')

    def test_home_banner_image_is_clickable_without_button(self):
        banner = Banner.objects.create(
            title='Banner Click Ảnh',
            link='https://example.com/rings',
            image=self._make_image('ring.gif'),
        )

        response = self.client.get(reverse('products:home'))

        self.assertContains(response, banner.image.url)
        self.assertContains(
            response,
            '<a href="https://example.com/rings" class="d-block text-decoration-none">',
            html=False,
        )
        self.assertNotContains(response, 'Banner Click Ảnh')
        self.assertNotContains(response, 'Khám phá ngay')
        self.assertNotContains(response, 'class="hero-content text-white"')

    def test_home_banner_keeps_description_with_clickable_image(self):
        Banner.objects.create(
            title='Banner Khuyến Mãi 2026',
            description='Ưu đãi trang sức vàng 18K',
            link='https://example.com/promo',
            image=self._make_image('promo.gif'),
        )

        response = self.client.get(reverse('products:home'))

        self.assertNotContains(response, 'Banner Khuyến Mãi 2026')
        self.assertNotContains(response, 'Khám phá ngay')
        self.assertContains(response, 'Ưu đãi trang sức vàng 18K')
        self.assertContains(
            response,
            '<a href="https://example.com/promo" class="d-block text-decoration-none">',
            html=False,
        )
