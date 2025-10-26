"""
URL configuration for bookware project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""

# Milica Đurđević   -   0049/22
# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import path
from .views import (index, signin, register, logout, profile, admin_report, admin_request,
                    lists, forgotten_password, book_details, lists_view, add_book_to_list, remove_book_from_list,
                    add_list, add_review,
                    update_user, change_password, vip_request, remove_list, report_review,
                    like_review, move_book)

urlpatterns = [
    path('', index, name='index'),
    path('signin/', signin, name='signin'),
    path('register/', register, name='register'),
    path('logout/', logout, name='logout'),
    path('profile/', profile, name='profile'),
    path('report/', admin_report, name = 'admin_report'),
    path('request/', admin_request, name='admin_request'),
    path('lists/', lists, name = 'lists'),
    path('lists/<str:list_name>/', lists_view, name = 'lists_view'),
    path('forgotten_password/', forgotten_password, name = 'forgotten_password'),
    path('book/<str:book_id>/', book_details, name = 'book_details'),
    path('add_book_to_list/', add_book_to_list, name = 'add_book_to_list'),
    path('remove_book_from_list/', remove_book_from_list, name = 'remove_book_from_list'),
    path('move_book/', move_book, name = 'move_book'),
    path('add_list/', add_list, name='add_list'),
    path('remove_list/', remove_list, name='remove_list'),
    path('update_user/', update_user, name = 'update_user'),
    path('change_password/', change_password, name = 'change_password'),
    path('vip_request/', vip_request, name = "vip_request"),
    path("book/<str:book_id>/add_review/", add_review, name="add_review"),
    path("report_review/<int:review_id>", report_review, name="report_review"),
    path("like_review/<int:review_id>/", like_review, name="like_review"),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)