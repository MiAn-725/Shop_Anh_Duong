from django.test import TestCase

from django.urls import reverse

from .models import Category, Product, ProductVariant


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
