from django.contrib.auth.forms import UserCreationForm

from app.models import User


class UserCreationForm(UserCreationForm):

    class Meta(UserCreationForm.Meta):
        model = User
        fiels = UserCreationForm.Meta.fields + ('email',)