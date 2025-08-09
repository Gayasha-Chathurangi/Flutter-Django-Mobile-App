from django.urls import path
from . import views

urlpatterns = [
    path('calculator/api/', views.calculate),

]