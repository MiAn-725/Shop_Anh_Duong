from django.contrib.auth.models import User
from django.test import TestCase
from django.urls import reverse

from orders.models import Order, OrderItem
from .models import Category, Product, ProductReview, ProductVariant


class ProductVariantDetailTests(TestCase):
    def test_product_detail_displays_sizes_and_marks_out_of_stock(self):
        category = Category.objects.create(name='Nhẫn')
        product = Product.objects.create(
            name='Nhẫn vàng',
            sku='RING-DETAIL-001',
            category=category,
            price=1000000,
        )
        ProductVariant.objects.create(product=product, size='14', stock_quantity=2)
        ProductVariant.objects.create(product=product, size='16', stock_quantity=0)

        response = self.client.get(
            reverse('products:product_detail', args=[product.slug]),
        )

        self.assertContains(response, 'name="variant"')
        self.assertContains(response, '14 - Còn 2')
        self.assertContains(response, '16 - Hết hàng')


class ProductReviewPaginationAndSupportTests(TestCase):
    def test_customer_review_submission_and_verified_purchase(self):
        user = User.objects.create_user(username='reviewer', password='test-password')
        category = Category.objects.create(name='Bông tai')
        product = Product.objects.create(
            name='Bông tai ngọc trai',
            sku='EAR-REV-001',
            category=category,
            price=800000,
        )
        order = Order.objects.create(
            order_code='DHDELIVERED1',
            user=user,
            recipient_name='Reviewer',
            recipient_phone='0912345678',
            shipping_address='Ha Noi',
            subtotal=800000,
            total_amount=800000,
            status='delivered',
        )
        OrderItem.objects.create(
            order=order,
            product=product,
            product_name=product.name,
            product_sku=product.sku,
            quantity=1,
            unit_price=800000,
            subtotal=800000,
        )

        self.client.force_login(user)
        response = self.client.post(
            reverse('products:submit_review', args=[product.slug]),
            {'rating': 5, 'comment': 'Rất sáng và đẹp!'},
        )
        self.assertEqual(response.status_code, 302)
        review = ProductReview.objects.get(product=product, user=user)
        self.assertEqual(review.rating, 5)
        self.assertTrue(review.is_verified_purchase)

    def test_product_list_paginates_at_12_items(self):
        category = Category.objects.create(name='Mặt dây')
        for idx in range(15):
            Product.objects.create(
                name=f'Sản phẩm {idx}',
                sku=f'PAGE-{idx:03d}',
                category=category,
                price=500000,
            )

        page1 = self.client.get(reverse('products:product_list'))
        self.assertEqual(len(page1.context['products']), 12)
        page2 = self.client.get(reverse('products:product_list') + '?page=2')
        self.assertEqual(len(page2.context['products']), 3)

    def test_support_page_renders(self):
        response = self.client.get(reverse('products:support'))
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'Hướng dẫn đo size nhẫn')
