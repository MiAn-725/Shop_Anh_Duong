from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.core.paginator import Paginator
from django.db.models import Avg, F, Q
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse
from django.utils import timezone
from django.views.decorators.http import require_POST

from inventory.models import Inventory
from orders.models import OrderItem
from promotions.models import Banner
from .models import Category, Material, Product, ProductReview, ProductVariant


from django.db.models.functions import Coalesce


PRODUCTS_PER_PAGE = 12


def home(request):
    """Trang chủ"""
    today = timezone.localdate()
    banners = Banner.objects.filter(
        is_active=True
    ).filter(
        Q(start_date__isnull=True) | Q(start_date__lte=today)
    ).filter(
        Q(end_date__isnull=True) | Q(end_date__gte=today)
    ).order_by('order', '-id')

    featured_products = Product.objects.filter(
        status='active', is_featured=True
    ).select_related('category').prefetch_related('images', 'variants')[:8]

    new_products = Product.objects.filter(
        status='active'
    ).select_related('category').prefetch_related('images', 'variants').order_by('-created_at')[:8]

    categories = Category.objects.filter(is_active=True, parent=None)

    context = {
        'banners': banners,
        'featured_products': featured_products,
        'new_products': new_products,
        'categories': categories,
    }
    return render(request, 'products/home.html', context)


def product_list(request):
    """Danh sách tất cả sản phẩm, có lọc & tìm kiếm"""
    products = Product.objects.filter(status='active').select_related('category', 'material').prefetch_related('images', 'variants').annotate(
        effective_price=Coalesce('sale_price', 'price')
    )

    # Lọc theo danh mục
    category_slug = request.GET.get('category')
    selected_category = None
    if category_slug:
        selected_category = get_object_or_404(Category, slug=category_slug)
        products = products.filter(category=selected_category)

    # Lọc theo chất liệu
    selected_materials = [m for m in request.GET.getlist('material') if m.isdigit()]
    if selected_materials:
        products = products.filter(material_id__in=selected_materials)

    # Lọc theo kích cỡ
    selected_sizes = [s.strip() for s in request.GET.getlist('size') if s.strip()]
    if selected_sizes:
        products = products.filter(
            variants__size__in=selected_sizes,
            variants__is_active=True
        ).distinct()

    # Lọc theo tình trạng
    on_sale = request.GET.get('on_sale') == '1'
    if on_sale:
        products = products.filter(
            sale_price__isnull=False,
            sale_price__gt=0,
            sale_price__lt=F('price')
        )

    in_stock = request.GET.get('in_stock') == '1'
    if in_stock:
        products = products.filter(
            Q(
                variants__isnull=True,
                inventory__isnull=True,
            ) |
            Q(
                variants__isnull=True,
                inventory__quantity__gt=0,
            ) |
            Q(variants__is_active=True, variants__stock_quantity__gt=0)
        ).distinct()

    # Lọc theo giá
    min_price = request.GET.get('min_price', '').strip()
    max_price = request.GET.get('max_price', '').strip()
    if min_price:
        try:
            products = products.filter(effective_price__gte=int(min_price))
        except ValueError:
            min_price = ''
    if max_price:
        try:
            products = products.filter(effective_price__lte=int(max_price))
        except ValueError:
            max_price = ''

    # Sắp xếp
    sort = request.GET.get('sort', 'newest')
    if sort == 'price_asc':
        products = products.order_by('effective_price')
    elif sort == 'price_desc':
        products = products.order_by('-effective_price')
    elif sort == 'name':
        products = products.order_by('name')
    else:
        products = products.order_by('-created_at')

    categories = Category.objects.filter(is_active=True)
    materials = Material.objects.all().order_by('name')
    available_sizes = (
        ProductVariant.objects.filter(is_active=True, product__status='active')
        .values_list('size', flat=True)
        .distinct()
        .order_by('size')
    )
    has_active_filters = any([
        selected_category,
        selected_materials,
        selected_sizes,
        on_sale,
        in_stock,
        min_price,
        max_price,
    ])

    paginator = Paginator(products, PRODUCTS_PER_PAGE)
    page_obj = paginator.get_page(request.GET.get('page'))

    context = {
        'products': page_obj,
        'page_obj': page_obj,
        'categories': categories,
        'materials': materials,
        'available_sizes': available_sizes,
        'selected_category': selected_category,
        'selected_materials': [int(m) for m in selected_materials],
        'selected_sizes': selected_sizes,
        'on_sale': on_sale,
        'in_stock': in_stock,
        'sort': sort,
        'min_price': min_price,
        'max_price': max_price,
        'has_active_filters': has_active_filters,
    }
    return render(request, 'products/product_list.html', context)


def product_detail(request, slug):
    """Chi tiết sản phẩm"""
    product = get_object_or_404(Product, slug=slug, status='active')
    images = product.images.all()
    reviews = product.reviews.select_related('user').all()
    avg_rating = reviews.aggregate(avg=Avg('rating'))['avg']
    user_review = (
        reviews.filter(user=request.user).first()
        if request.user.is_authenticated
        else None
    )

    # Sản phẩm liên quan (cùng danh mục)
    related_products = Product.objects.filter(
        category=product.category, status='active'
    ).exclude(pk=product.pk).prefetch_related('images', 'variants')[:4]
    variants = product.variants.filter(is_active=True)
    has_variants = product.variants.exists()
    inventory = Inventory.objects.filter(product=product).first()

    context = {
        'product': product,
        'variants': variants,
        'has_variants': has_variants,
        'has_available_variants': variants.filter(stock_quantity__gt=0).exists(),
        'has_stock': (
            variants.filter(stock_quantity__gt=0).exists()
            if has_variants else inventory is None or inventory.quantity > 0
        ),
        'stock_tracked': has_variants or inventory is not None,
        'images': images,
        'reviews': reviews,
        'user_review': user_review,
        'avg_rating': round(avg_rating, 1) if avg_rating else None,
        'related_products': related_products,
    }
    return render(request, 'products/product_detail.html', context)


@login_required
@require_POST
def submit_review(request, slug):
    """Khách hàng gửi hoặc cập nhật đánh giá sản phẩm."""
    product = get_object_or_404(Product, slug=slug, status='active')
    review_url = f"{reverse('products:product_detail', args=[product.slug])}#reviews"

    try:
        rating = int(request.POST.get('rating', 0))
    except (TypeError, ValueError):
        rating = 0

    if rating < 1 or rating > 5:
        messages.error(request, 'Vui lòng chọn số sao đánh giá từ 1 đến 5.')
        return redirect(review_url)

    comment = request.POST.get('comment', '').strip()
    is_verified = OrderItem.objects.filter(
        order__user=request.user,
        order__status='delivered',
        product=product,
    ).exists()

    ProductReview.objects.update_or_create(
        product=product,
        user=request.user,
        defaults={
            'rating': rating,
            'comment': comment,
            'is_verified_purchase': is_verified,
        },
    )
    messages.success(request, 'Cảm ơn bạn đã gửi đánh giá sản phẩm!')
    return redirect(review_url)


def category_detail(request, slug):
    """Sản phẩm theo danh mục"""
    category = get_object_or_404(Category, slug=slug, is_active=True)
    products = Product.objects.filter(
        category=category, status='active'
    ).select_related('material').prefetch_related('images', 'variants')

    context = {
        'category': category,
        'products': products,
    }
    return render(request, 'products/category_detail.html', context)


def search(request):
    """Tìm kiếm sản phẩm"""
    query = request.GET.get('q', '').strip()
    products = Product.objects.none()

    if query:
        products = Product.objects.filter(
            Q(name__icontains=query) |
            Q(description__icontains=query) |
            Q(sku__icontains=query) |
            Q(category__name__icontains=query) |
            Q(material__name__icontains=query),
            status='active'
        ).distinct().prefetch_related('images', 'variants')

    paginator = Paginator(products, PRODUCTS_PER_PAGE)
    page_obj = paginator.get_page(request.GET.get('page'))

    context = {
        'query': query,
        'products': page_obj,
        'page_obj': page_obj,
        'count': paginator.count,
    }
    return render(request, 'products/search.html', context)


def support(request):
    """Trang chính sách hỗ trợ và hướng dẫn chọn size."""
    return render(request, 'products/support.html')
