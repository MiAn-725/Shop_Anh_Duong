from django.urls import path
from . import views

app_name = 'orders'

urlpatterns = [
    path('checkout/', views.checkout, name='checkout'),
    path('place/', views.place_order, name='place_order'),
    path('success/<str:order_code>/', views.order_success, name='order_success'),
    path('detail/<str:order_code>/', views.order_detail, name='order_detail'),
    path('cancel/<str:order_code>/', views.cancel_order, name='cancel_order'),
]
