from django.urls import path
from wol_app import views

urlpatterns = [
    path('', views.login_view, name='login'),
    path('success/', views.success_view, name='success'),
]
