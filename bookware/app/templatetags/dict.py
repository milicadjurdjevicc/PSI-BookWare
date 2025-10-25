# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

from math import floor

from django import template

from app import want_to_read_books_list, reading_books_list
from app.helper_functions import get_book_reviews
from app.models import Review, User

register = template.Library()

@register.filter
def get_item(dict, key):
    """
    **Opis:**

    Vraća vrednost iz rečnika.
    """
    return dict.get(key, "err")

@register.filter
def sub(val1, val2):
    """
    **Opis:**

    Oduzima dve vrednosti, date kao string parametri, i vraća rezultat.
    """
    return int(val1) - int(val2)

@register.simple_tag
def in_range(end):
    """
    **Opis:**

    Vraća ``Iterable`` za vrednost parametra.
    """
    return range(end)

@register.simple_tag
def get_review_rating(user, book):
    """
    **Opis:**

    Dohvata ocenu knjige od strane korisnika, ako je ocenio bilo koje izdanje te knjige.
    """
    review = get_book_reviews(book.title, book.author.split(", ")[0]).filter(user=user)
    if review.exists():
        return review.get().rating
    return 0

@register.simple_tag
def is_regular_user(user):
    """
    **Opis:**

    Provera da li je tip korisnika regularan i vraća rezultat.
    """
    return user.type == User.UserType.REGULAR

@register.simple_tag
def user_level(user):
    """
    **Opis:**

    Vraća nivo korisnika, izračunat koristeći broj pročitanih knjiga.
    """
    return floor(user.read_books / 3)

@register.simple_tag
def user_percentage_progress(user):
    """
    **Opis:**

    Vraća napredak ka sledećem nivou, izražen u procentima.
    """
    return round((user.read_books % 3) * 100 / 3)

@register.simple_tag
def can_move(current_list):
    return current_list.name == reading_books_list or current_list.name == want_to_read_books_list