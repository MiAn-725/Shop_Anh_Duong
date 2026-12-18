from datetime import timedelta

from django.contrib.auth.models import User
from django.contrib.admin.sites import AdminSite
from django.test import TestCase
from django.test import RequestFactory
from django.urls import reverse
from django.utils import timezone

from cart.models import Cart, CartItem
from inventory.models import Inventory
from orders.admin import OrderAdmin
from products.models import Category, Product, ProductVariant
from promotions.models import Coupon
from .models import Order, OrderItem


class ProductVariantOrderTests(TestCase):
    def setUp(self):
        user = User.objects.create_user(username='buyer', password='test-password')
        self.client.force_login(user)
        category = Category.objects.create(name='Nhẫn')
        product = Product.objects.create(
            name='Nhẫn vàng',
            sku='RING-ORDER-001',
            category=category,
            price=1000000,
        )
        self.variant = ProductVariant.objects.create(
            product=product,
            size='14',
            stock_quantity=2,
        )
        cart = Cart.objects.create(user=user)
        CartItem.objects.create(
            cart=cart,
            product=product,
            variant=self.variant,
            quantity=1,
        )

    def test_order_records_size_and_decrements_variant_stock(self):
        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': '0900000000',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 302)
        order_item = OrderItem.objects.get()
        self.assertEqual(order_item.variant_size, '14')
        self.assertEqual(order_item.variant, self.variant)
        self.variant.refresh_from_db()
        self.assertEqual(self.variant.stock_quantity, 1)

    def test_order_cannot_be_placed_when_variant_stock_is_insufficient(self):
        self.variant.stock_quantity = 0
        self.variant.save(update_fields=['stock_quantity'])

        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': '0900000000',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 302)
        self.assertFalse(Order.objects.exists())
        self.assertFalse(OrderItem.objects.exists())

    def test_order_rejects_invalid_phone_number(self):
        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': 'not-a-phone',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 400)
        self.assertFalse(Order.objects.exists())
        self.assertContains(response, 'Số điện thoại không hợp lệ', status_code=400)


class NonVariantInventoryOrderTests(TestCase):
    def setUp(self):
        self.user = User.objects.create_user(
            username='buyer-no-variant',
            password='test-password',
        )
        self.client.force_login(self.user)
        category = Category.objects.create(name='Bông tai')
        product = Product.objects.create(
            name='Bông tai vàng',
            sku='EARRING-ORDER-001',
            category=category,
            price=500000,
        )
        cart = Cart.objects.create(user=self.user)
        CartItem.objects.create(cart=cart, product=product, quantity=1)
        self.inventory = Inventory.objects.create(product=product, quantity=2)

    def test_order_decrements_non_variant_inventory(self):
        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': '0900000000',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 302)
        self.inventory.refresh_from_db()
        self.assertEqual(self.inventory.quantity, 1)

    def test_order_is_rejected_when_non_variant_inventory_is_empty(self):
        self.inventory.quantity = 0
        self.inventory.save(update_fields=['quantity'])

        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': '0900000000',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 302)
        self.assertFalse(Order.objects.exists())

    def test_product_without_inventory_record_keeps_legacy_ordering(self):
        self.inventory.delete()

        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Nguyen Van A',
                'recipient_phone': '0900000000',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )

        self.assertEqual(response.status_code, 302)
        self.assertTrue(Order.objects.exists())
        self.assertFalse(Inventory.objects.filter(product__sku='EARRING-ORDER-001').exists())

    def test_cancelling_order_restores_tracked_inventory(self):
        order = Order.objects.create(
            order_code='DHNONVARIANT1',
            user=self.user,
            recipient_name='Nguyen Van A',
            recipient_phone='0900000000',
            shipping_address='Ha Noi',
            subtotal=500000,
            total_amount=530000,
        )
        OrderItem.objects.create(
            order=order,
            product=self.inventory.product,
            product_name='Bông tai vàng',
            product_sku='EARRING-ORDER-001',
            quantity=1,
            unit_price=500000,
            subtotal=500000,
        )
        self.inventory.quantity = 1
        self.inventory.save(update_fields=['quantity'])

        order.status = 'cancelled'
        OrderAdmin(Order, AdminSite()).save_model(
            RequestFactory().post('/admin/orders/order/'),
            order,
            None,
            change=True,
        )

        self.inventory.refresh_from_db()
        self.assertEqual(self.inventory.quantity, 2)


class CouponAndCustomerCancelTests(TestCase):
    def setUp(self):
        self.user = User.objects.create_user(username='coupon-buyer', password='test-password')
        self.client.force_login(self.user)
        self.category = Category.objects.create(name='Lắc tay')
        self.product = Product.objects.create(
            name='Lắc tay vàng 18K',
            sku='BRACELET-COUPON-001',
            category=self.category,
            price=1000000,
        )
        self.inventory = Inventory.objects.create(product=self.product, quantity=5)
        cart = Cart.objects.create(user=self.user)
        CartItem.objects.create(cart=cart, product=self.product, quantity=1)
        now = timezone.now()
        self.coupon = Coupon.objects.create(
            code='GIAM10',
            discount_type='percent',
            discount_value=10,
            min_order_amount=500000,
            max_discount_amount=150000,
            usage_limit=5,
            start_date=now - timedelta(days=1),
            end_date=now + timedelta(days=5),
            is_active=True,
        )

    def test_place_order_applies_valid_coupon_and_free_shipping(self):
        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Tran Thi B',
                'recipient_phone': '0912345678',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
                'coupon_code': 'giam10',
            },
        )
        self.assertEqual(response.status_code, 302)
        order = Order.objects.get()
        self.assertEqual(order.coupon_code, 'GIAM10')
        self.assertEqual(order.discount_amount, 100000)
        self.assertEqual(order.shipping_fee, 0)
        self.assertEqual(order.total_amount, 900000)
        self.coupon.refresh_from_db()
        self.assertEqual(self.coupon.used_count, 1)

    def test_place_order_rejects_invalid_coupon(self):
        response = self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Tran Thi B',
                'recipient_phone': '0912345678',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
                'coupon_code': 'KHONGTONTAI',
            },
        )
        self.assertEqual(response.status_code, 400)
        self.assertFalse(Order.objects.exists())
        self.assertContains(response, 'Mã giảm giá không tồn tại', status_code=400)

    def test_customer_can_cancel_pending_order_and_restore_stock(self):
        self.client.post(
            reverse('orders:place_order'),
            {
                'recipient_name': 'Tran Thi B',
                'recipient_phone': '0912345678',
                'shipping_address': 'Ha Noi',
                'payment_method': 'cod',
            },
        )
        order = Order.objects.get()
        self.inventory.refresh_from_db()
        self.assertEqual(self.inventory.quantity, 4)

        response = self.client.post(reverse('orders:cancel_order', args=[order.order_code]))
        self.assertEqual(response.status_code, 302)
        order.refresh_from_db()
        self.inventory.refresh_from_db()
        self.assertEqual(order.status, 'cancelled')
        self.assertEqual(self.inventory.quantity, 5)

    def test_customer_cannot_cancel_confirmed_order(self):
        order = Order.objects.create(
            order_code='DHCONFIRMED1',
            user=self.user,
            recipient_name='Tran Thi B',
            recipient_phone='0912345678',
            shipping_address='Ha Noi',
            subtotal=1000000,
            shipping_fee=0,
            total_amount=1000000,
            status='confirmed',
        )
        response = self.client.post(reverse('orders:cancel_order', args=[order.order_code]))
        self.assertEqual(response.status_code, 302)
        order.refresh_from_db()
        self.assertEqual(order.status, 'confirmed')
