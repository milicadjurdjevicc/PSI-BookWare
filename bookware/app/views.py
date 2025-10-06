import random

from django.http import HttpResponse
from django.shortcuts import render

# Create your views here.

def index(request):
    return render(request, 'index.html')

def login(request):
    random_number = random.randint(1, 100)
    return render(request, 'login.html', { "number" : random_number})