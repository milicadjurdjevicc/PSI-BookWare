# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

import textwrap

import requests
from bs4 import BeautifulSoup

from app.models import Book, InList, Review
from django.db.models import Avg


#api_key = "AIzaSyBtOuUbexvbP9dQpOBmmxazHMxLuII6zKM"
#api_key = "AIzaSyDjYoCKvt0xPbMEdjuwTxKG333aWdGNc0U"
#api_key = "AIzaSyDbDnGWtRHBCDvLU_RFZtR0-bVDLQt6xHM"
api_key = "AIzaSyAKny3KN39lB0HQ0M0kO4wuB2ShuBkMaME"

def get_book_by_id(book_id):
    """
    **Opis:**

    Služi za rad sa Google Books API. Vraća informacije izvučene iz zahteva, kao i skraćen opis knjige.
    """
    url = f"https://www.googleapis.com/books/v1/volumes/{book_id}?key={api_key}"
    response = requests.get(url)
    data = response.json()
    volume_info = data.get("volumeInfo", {})

    raw_description = volume_info.get("description", "No description.")
    soup = BeautifulSoup(raw_description, "html.parser")
    clean_description = soup.get_text()

    short_description = textwrap.shorten(clean_description, width=500, placeholder="...")

    return data, volume_info, short_description



def get_book_rating(title, first_author):
    """
    **Opis:**

    Dohvata ocenu knjige.
    """
    books = Book.objects.filter(title=title).filter(author__contains=first_author)
    if books.exists():
        return books.first().average_rating
    return -1

def get_book_reviews(title, first_author):
    """
    **Opis:**

    Dohvata recenzije svih izdanja knjige.
    """
    books = Book.objects.filter(title=title, author__contains=first_author)
    reviews = Review.objects.filter(book__in=books).select_related("user").order_by("-id")
    return reviews

def set_book_rating(title, author, average_rating):
    """
    **Opis:**

    Postavlja ocenu za sva izdanja knjige.
    """
    books = Book.objects.filter(title=title).filter(author__contains=author)
    for book in books:
        book.average_rating = average_rating
        book.save()

def delete_book_if_not_in_use(book_id):
    """
    **Opis:**

    Uklanja knjigu iz baze ako više nije u upotrebi (ako nije u listama i nema ocene).
    """
    if not InList.objects.filter(book_id=book_id).exists() and not Review.objects.filter(book_id=book_id).exists():
        Book.objects.filter(id=book_id).delete()