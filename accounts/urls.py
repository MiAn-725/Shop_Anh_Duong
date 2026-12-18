from django.urls import path
from . import views

app_name = 'accounts'

urlpatterns = [
    path('register/', views.register, name='register'),
    path('login/', views.login_view, name='login'),
    path('logout/', views.logout_view, name='logout'),
    path('profile/', views.profile, name='profile'),
    path('profile/edit/', views.edit_profile, name='edit_profile'),
    path('addresses/', views.address_list, name='address_list'),
    path('addresses/<int:address_id>/default/', views.address_set_default, name='address_set_default'),
    path('addresses/<int:address_id>/delete/', views.address_delete, name='address_delete'),
    path('orders/', views.my_orders, name='my_orders'),
]
