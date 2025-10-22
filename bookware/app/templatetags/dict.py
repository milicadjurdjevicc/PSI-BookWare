from django import template

from app.models import Review, User

register = template.Library()

@register.filter
def get_item(dict, key):
    return dict.get(key, "err")

@register.filter
def sub(val1, val2):
    return int(val1) - int(val2)

@register.simple_tag
def in_range(end):
    return range(end)

@register.simple_tag
def get_review_rating(user, book):
    review = Review.objects.filter(user=user, book=book)
    if review.exists():
        return review.get().rating
    return 0

@register.simple_tag
def is_regular_user(user):
    return user.type == User.UserType.REGULAR