import random

import django.contrib.auth
from django.contrib.auth import login
from django.contrib.auth.forms import AuthenticationForm
from django.http import HttpResponse
from django.shortcuts import render, redirect
import requests
from app import translation
from app.forms import UserCreationForm, ForgottenPasswordForm, VerificationCodeForm


# Create your views here.

#def index(request):
    #return render(request, 'index.html')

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


def index(request):
    api_key = "AIzaSyBtOuUbexvbP9dQpOBmmxazHMxLuII6zKM"  #stavila sam moj API
    query = request.GET.get("q", "subject:romance")  # default prikaz knjiga kada nema pretrage
    url = f"https://www.googleapis.com/books/v1/volumes?q={query}&maxResults=12&key={api_key}"

    response = requests.get(url)
    data = response.json()

    knjige = []
    for item in data.get("items", []):
        volume_info = item.get("volumeInfo", {})
        knjige.append({
            "naslov": volume_info.get("title", "N/A"),
            "autor": ", ".join(volume_info.get("authors", ["Nepoznat"])),
            "opis": volume_info.get("description", "")[:200] + "...",
            "slika": volume_info.get("imageLinks", {}).get("thumbnail", ""),
        })

    return render(request, "index.html", {"knjige": knjige, "query": query})

def admin_report(request):
    #trebace provera da li je admin ulogovan, ako nije da mu se ne da da pristupi ovoj stranici
    return render(request, 'admin_report.html')

def admin_request(request):
    # trebace provera da li je admin ulogovan, ako nije da mu se ne da da pristupi ovoj stranici
    return render(request, 'admin_request.html')

def book_view(request):
    return render(request, 'book_view.html')

def lists(request):
    return render(request, 'lists.html')

def forgotten_password(request):
    if request.method=="POST":
        return 0
    form = ForgottenPasswordForm()
    verification_form = VerificationCodeForm()
    return render(request, 'forgotten_password.html', {'form': form, 'verification': verification_form})