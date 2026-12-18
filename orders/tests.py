from django.contrib.auth.models import User
from django.contrib.admin.sites import AdminSite
from django.test import TestCase
from django.test import RequestFactory
from django.urls import reverse

from cart.models import Cart, CartItem
from inventory.models import Inventory
from orders.admin import OrderAdmin
from products.models import Category, Product, ProductVariant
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
