from django.contrib.auth.models import User
from django.test import TestCase
from django.urls import reverse

from inventory.models import Inventory
from products.models import Category, Product, ProductVariant
from .models import Cart, CartItem


class ProductVariantCartTests(TestCase):
    def setUp(self):
        category = Category.objects.create(name='Nhẫn')
        self.product = Product.objects.create(
            name='Nhẫn vàng',
            sku='RING-001',
            category=category,
            price=1000000,
        )
        self.small = ProductVariant.objects.create(
            product=self.product,
            size='14',
            stock_quantity=2,
        )
        self.large = ProductVariant.objects.create(
            product=self.product,
            size='16',
            stock_quantity=3,
        )
        self.add_url = reverse('cart:cart_add', args=[self.product.pk])

    def test_size_is_required_for_products_with_variants(self):
        response = self.client.post(self.add_url, {'quantity': 1})

        self.assertRedirects(
            response,
            reverse('products:product_detail', args=[self.product.slug]),
        )
        self.assertFalse(Cart.objects.exists())

    def test_each_size_has_a_separate_cart_line(self):
        self.client.post(self.add_url, {'variant': self.small.pk, 'quantity': 1})
        self.client.post(self.add_url, {'variant': self.large.pk, 'quantity': 2})

        cart = Cart.objects.get(session_key=self.client.session.session_key)
        items = list(cart.items.order_by('variant__size'))
        self.assertEqual(len(items), 2)
        self.assertEqual(
            [(item.variant.size, item.quantity) for item in items],
            [('14', 1), ('16', 2)],
        )

    def test_add_to_cart_cannot_exceed_variant_stock(self):
        response = self.client.post(
            self.add_url,
            {'variant': self.small.pk, 'quantity': 3},
        )

        self.assertRedirects(
            response,
            reverse('products:product_detail', args=[self.product.slug]),
        )
        self.assertFalse(CartItem.objects.exists())

    def test_non_variant_product_with_zero_inventory_cannot_be_added(self):
        product = Product.objects.create(
            name='Bông tai bạc',
            sku='EARRING-CART-001',
            category=self.product.category,
            price=500000,
        )
        Inventory.objects.create(product=product, quantity=0)

        response = self.client.post(
            reverse('cart:cart_add', args=[product.pk]),
            {'quantity': 1},
        )

        self.assertRedirects(
            response,
            reverse('products:product_detail', args=[product.slug]),
        )
        self.assertFalse(CartItem.objects.filter(product=product).exists())


class CartShippingAndMergeTests(TestCase):
    def setUp(self):
        self.category = Category.objects.create(name='Dây chuyền')
        self.cheap_product = Product.objects.create(
            name='Dây chuyền bạc',
            sku='NECK-CHEAP-001',
            category=self.category,
            price=300000,
        )
        self.expensive_product = Product.objects.create(
            name='Dây chuyền vàng',
            sku='NECK-EXP-001',
            category=self.category,
            price=600000,
        )

    def test_cart_detail_charges_shipping_below_500k_and_free_above(self):
        self.client.post(
            reverse('cart:cart_add', args=[self.cheap_product.pk]),
            {'quantity': 1},
        )
        response = self.client.get(reverse('cart:cart_detail'))
        self.assertEqual(response.context['shipping_fee'], 30000)
        self.assertEqual(response.context['total_amount'], 330000)
        self.assertContains(response, '330.000đ')

        self.client.post(
            reverse('cart:cart_add', args=[self.expensive_product.pk]),
            {'quantity': 1},
        )
        response = self.client.get(reverse('cart:cart_detail'))
        self.assertEqual(response.context['shipping_fee'], 0)
        self.assertEqual(response.context['total_amount'], 900000)
        self.assertContains(response, 'Miễn phí')

    def test_guest_cart_merges_into_user_cart_on_login(self):
        user = User.objects.create_user(username='shopper', password='strong-password-123')
        self.client.post(
            reverse('cart:cart_add', args=[self.cheap_product.pk]),
            {'quantity': 2},
        )
        response = self.client.get(reverse('products:home'))
        self.assertContains(response, '<span class="cart-badge">2</span>', html=True)

        self.client.post(
            reverse('accounts:login'),
            {'username': 'shopper', 'password': 'strong-password-123'},
        )
        user_cart = Cart.objects.get(user=user)
        self.assertEqual(user_cart.total_items, 2)
        self.assertFalse(Cart.objects.filter(user__isnull=True).exists())
