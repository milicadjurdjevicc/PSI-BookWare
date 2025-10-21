import random
import textwrap
import django.contrib.auth
from django.contrib.auth import login
from django.contrib.auth.forms import AuthenticationForm
from django.http import HttpResponse
from django.shortcuts import render, redirect
import requests
from app import translation
from app.forms import UserCreationForm, ForgottenPasswordForm, VerificationCodeForm
from bs4 import BeautifulSoup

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

    books = []
    for item in data.get("items", []):
        volume_info = item.get("volumeInfo", {})
        books.append({
            "id": item.get("id"),
            "title": volume_info.get("title", "N/A"),
            "author": ", ".join(volume_info.get("authors", ["Nepoznat"])),
            "description": volume_info.get("description", "")[:200] + "...",
            "image": volume_info.get("imageLinks", {}).get("thumbnail", ""),
        })

    return render(request, "index.html", {"books": books, "query": query})


def admin_report(request):
    #trebace provera da li je admin ulogovan, ako nije da mu se ne da da pristupi ovoj stranici
    return render(request, 'admin_report.html')

def admin_request(request):
    # trebace provera da li je admin ulogovan, ako nije da mu se ne da da pristupi ovoj stranici
    return render(request, 'admin_request.html')


def lists(request):
    return render(request, 'lists.html')

def forgotten_password(request):
    if request.method=="POST":
        return 0
    form = ForgottenPasswordForm()
    verification_form = VerificationCodeForm()
    return render(request, 'forgotten_password.html', {'form': form, 'verification': verification_form})

def book_details(request, book_id):
    api_key = "AIzaSyBtOuUbexvbP9dQpOBmmxazHMxLuII6zKM"
    url = f"https://www.googleapis.com/books/v1/volumes/{book_id}?key={api_key}"
    response = requests.get(url)
    data = response.json()
    volume_info = data.get("volumeInfo", {})

    raw_description = volume_info.get("description", "Nema opisa.")
    soup = BeautifulSoup(raw_description, "html.parser")
    clean_description = soup.get_text()

    short_description = textwrap.shorten(clean_description, width=500, placeholder="...")

    book = {
        "title": volume_info.get("title", "N/A"),
        "author": ", ".join(volume_info.get("authors", ["Nepoznat"])),
        "description": short_description,
        "year": volume_info.get("publishedDate", "Nepoznato"),
        "rating": volume_info.get("averageRating", "N/A"),
        "image": volume_info.get("imageLinks", {}).get("thumbnail", ""),
        "num_of_pages": volume_info.get("pageCount", "Nepoznato"),
        "categories": ", ".join(volume_info.get("categories", [])),
    }

    return render(request, "book_details.html", {"book": book})