from django.contrib.auth.models import AbstractUser
from django.core.validators import MaxValueValidator, MinValueValidator
from django.db import models
from django.utils import timezone


# Create your models here.

class User(AbstractUser):
    class UserType(models.IntegerChoices):
        REGULAR = 1
        VIP = 2
        ADMIN = 3

    nickname = models.CharField(max_length=30, blank=True)
    type = models.IntegerField(choices=UserType.choices, default=UserType.REGULAR, blank=True)
    level = models.IntegerField(default=0, blank=True)
    icon = models.ImageField(null=True, upload_to="profile_icons")
    private_information = models.CharField(max_length=100, null=False, default="Default")


class Book(models.Model):
    site_id = models.CharField(max_length=30, blank=False)

    title = models.CharField(max_length=100)
    author = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    # year = models.IntegerField(blank=True)
    image = models.URLField(null=True, max_length=400)
    # num_of_pages = models.IntegerField(blank=True)
    # categories = models.TextField(blank=True)

    average_rating = models.FloatField(default=0)

class Genre(models.Model):
    name = models.CharField(max_length=30)

class BookGenre(models.Model):
    pk = models.CompositePrimaryKey("book_id", "genre_id")

    genre = models.ForeignKey(Genre, on_delete=models.CASCADE)
    book = models.ForeignKey(Book, on_delete=models.CASCADE)

class List(models.Model):
    name = models.CharField(max_length=45)
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    default_list = models.BooleanField(default=False)

class InList(models.Model):
    pk = models.CompositePrimaryKey("book_id", "list_id")

    book = models.ForeignKey(Book, on_delete=models.CASCADE)
    list = models.ForeignKey(List, on_delete=models.CASCADE)

    date_added = models.DateField(default=timezone.now)

class Review(models.Model):
    book = models.ForeignKey(Book, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    rating = models.IntegerField(
        choices=[
            (1, '★☆☆☆☆'),
            (2, '★★☆☆☆'),
            (3, '★★★☆☆'),
            (4, '★★★★☆'),
            (5, '★★★★★')
        ],
        validators=[MinValueValidator(1), MaxValueValidator(5)],
    )
    comment = models.TextField(blank=True, null=True)
    date = models.DateField(default=timezone.now)
    num_of_likes = models.IntegerField(default=0)
    num_of_reports = models.IntegerField(default=0)

class Like(models.Model):
    pk = models.CompositePrimaryKey("review_id", "user_id")

    review = models.ForeignKey(Review, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE)

class ReviewReport(models.Model):
    review = models.ForeignKey(Review, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE, null = True)
    description = models.TextField()

class VipRequest(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    motivation = models.TextField()
