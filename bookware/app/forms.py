# Milica Đurđević   -   0049/22
# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

from django.contrib.auth.forms import UserCreationForm
from django import forms

from app.models import User, Review


class UserCreationForm(UserCreationForm):
    """
    **Opis:**

    Forma koja se koristi za registraciju korisnika.
    """

    class Meta(UserCreationForm.Meta):
        model = User
        fields = UserCreationForm.Meta.fields + ('email', 'nickname', 'private_information')


class ForgottenPasswordForm(forms.Form):
    """
    **Opis:**

    Forma koja se koristi za povratak zaboravljene lozinke korisnika.
    """
    username = forms.CharField(label='Username', max_length='100', required=True,
                               widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Enter your username'}))
    private_information = forms.CharField(label='Private information', max_length='100', required=True,
                               widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Enter the information you provided while registering'}))


class ReviewForm(forms.ModelForm):
    """
    **Opis:**

    Forma koja se koristi za ocenjivanje knjige.
    """

    class Meta:
        model = Review
        fields=['rating', 'comment']
        widgets = {
            'rating' : forms.Select(
                attrs = {'class': 'form-select'},
                choices = [
                    (1, '★☆☆☆☆'),
                    (2, '★★☆☆☆'),
                    (3, '★★★☆☆'),
                    (4, '★★★★☆'),
                    (5, '★★★★★')
                ],
            ),
            'comment' : forms.Textarea(attrs = {
                'class': 'form-control',
                'rows': 4,
                'placeholder': 'Write your review here'
            })
        }