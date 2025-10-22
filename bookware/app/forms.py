from django.contrib.auth.forms import UserCreationForm
from django import forms

from app.models import User

class UserCreationForm(UserCreationForm):

    class Meta(UserCreationForm.Meta):
        model = User
        fields = UserCreationForm.Meta.fields + ('email', 'nickname')

class ForgottenPasswordForm(forms.Form):
    username = forms.CharField(label='Username', max_length='100', required = False,
                               widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': 'Enter your username or...'}))
    email = forms.CharField(label='Email', max_length='100', required = False,
                            widget=forms.EmailInput(attrs={'class': 'form-control', 'placeholder': 'Enter your email'}))
    recognition_way = forms.ChoiceField(
        label='Verification way',
        choices=[('email', 'Email'), ('username', 'Username')],
        widget=forms.RadioSelect,
        required=True
    )

class VerificationCodeForm(forms.Form):
    code = forms.IntegerField(label = 'Code', required=  True,
                             widget=forms.NumberInput(attrs={'class': 'form-control', 'placeholder': 'Unesite dobijeni kod'}))