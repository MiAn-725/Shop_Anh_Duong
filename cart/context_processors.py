from django.db.models import Sum

from products.models import Category
from .models import Cart


def storefront_context(request):
    """Provide global cart item count (guest + logged-in) and active footer categories."""
    cart_item_count = 0
    if request.user.is_authenticated:
        cart_item_count = (
            Cart.objects.filter(user=request.user)
            .aggregate(total=Sum('items__quantity'))['total']
            or 0
        )
    elif getattr(request, 'session', None) and request.session.session_key:
        cart_item_count = (
            Cart.objects.filter(session_key=request.session.session_key, user__isnull=True)
            .aggregate(total=Sum('items__quantity'))['total']
            or 0
        )

    footer_categories = Category.objects.filter(is_active=True, parent=None).order_by('id')[:6]
    return {
        'cart_item_count': cart_item_count,
        'footer_categories': footer_categories,
    }
