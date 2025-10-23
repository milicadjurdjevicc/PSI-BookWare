# Stevan Vugdelija  -   0096/22

from django.contrib import admin
from .models import User
from django.contrib.auth.admin import UserAdmin

# Register your models here.

class UserAdmin(UserAdmin):
    """
    **Opis:**

    Izmenjen podrazumevani pregled za korisnika u administratorskom pregledu.
    """
    list_display = ('username', 'email', 'nickname', 'type', 'is_staff')
    fieldsets = [
        (
            None,
            {
                "fields": ['username', 'password', 'email', 'nickname', 'type', 'icon', 'is_staff'],
            },
        )
    ]

admin.site.register(User, UserAdmin)