import random

import django.contrib.auth
from django.contrib.auth import login
from django.contrib.auth.forms import AuthenticationForm
from django.http import HttpResponse
from django.shortcuts import render, redirect

from app import translation
from app.forms import UserCreationForm

# Create your views here.

def index(request):
    return render(request, 'index.html')

def signin(request):
    if request.user.is_authenticated:
        return redirect('index')

    if request.method == 'POST':
        form = AuthenticationForm(data=request.POST)
        if form.is_valid():
            user = form.get_user()
            login(request, user)
            return redirect('index')
    else:
        form = AuthenticationForm()

    return render(request, 'signin.html', {'form': form, 'translation': translation})

def register(request):
    if request.method == 'POST':
        form = UserCreationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            return redirect('index')
    else:
        form = UserCreationForm()

    return render(request, 'register.html', {'form': form, 'translation': translation})

def logout(request):
    django.contrib.auth.logout(request)
    return redirect('signin')

def profile(request):
    if request.user.is_authenticated:
        return render(request, 'profile.html')
    return redirect('signin')