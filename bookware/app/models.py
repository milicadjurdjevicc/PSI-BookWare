# Milica Đurđević   -   0049/22
# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

from django.contrib.auth.models import AbstractUser
from django.core.validators import MaxValueValidator, MinValueValidator
from django.db import models
from django.utils import timezone


# Create your models here.

class User(AbstractUser):
    """
    **Opis:**

    Čuva podatke jednog korisnika sistema, za obične i VIP korisnike, kao i za administratore sistema.
    """
    class UserType(models.IntegerChoices):
        REGULAR = 1
        VIP = 2
        ADMIN = 3

    nickname = models.CharField(max_length=30, blank=True)
    type = models.IntegerField(choices=UserType.choices, default=UserType.REGULAR, blank=True)
    icon = models.ImageField(null=True, upload_to="profile_icons")
    private_information = models.CharField(max_length=100, null=False, default="Default")
    read_books = models.IntegerField(default=0)


class Book(models.Model):
    """
    **Opis:**

    Čuva podatke o knjizi. Knjiga se evidentira u bazi kada je to potrebno, pri ocenjivanju ili dodavanja u listu.
    """
    site_id = models.CharField(max_length=30, blank=False)

    title = models.CharField(max_length=100)
    author = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    # year = models.IntegerField(blank=True)
    image = models.URLField(null=True, max_length=400)
    # num_of_pages = models.IntegerField(blank=True)
    # categories = models.TextField(blank=True)

    average_rating = models.FloatField(default=0)


class List(models.Model):
    """
    **Opis:**

    Predstavlja listu knjiga u sistemu. Svakom korisniku se dodeljuju 3 podrazumevane liste (Read, Reading, Want to read).
    """
    name = models.CharField(max_length=45)
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    default_list = models.BooleanField(default=False)

class InList(models.Model):
    """
    **Opis:**

    Zapisi se kreiraju kada se knjiga dodaje u listu. Čuva se i datum dodavanja.
    """
    pk = models.CompositePrimaryKey("book_id", "list_id")

    book = models.ForeignKey(Book, on_delete=models.CASCADE)
    list = models.ForeignKey(List, on_delete=models.CASCADE)

    date_added = models.DateField(default=timezone.now)


class Review(models.Model):
    """
    **Opis:**

    Korisnici mogu oceniti knjige koje pregledaju. Te ocene mogu videti i ostali korisnici, a za knjige se računa prosečna ocena koja se prikazuje u pregledu knjige.
    """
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
    """
    **Opis:**

    Korisnici mogu označiti da im se neka recenzija sviđa. Broj sviđanja se vidi na samoj recenziji.
    """
    pk = models.CompositePrimaryKey("review_id", "user_id")

    review = models.ForeignKey(Review, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE)


class ReviewReport(models.Model):
    """
    **Opis:**

    Korisnici mogu prijaviti recenziju ako smatraju da je neprikladna. Opcija za prijavu se nalazi na samoj recenziji. Admin ima mogućnost da ukloni recenziju.
    """
    review = models.ForeignKey(Review, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE, null=True)
    description = models.TextField()


class VipRequest(models.Model):
    """
    **Opis:**

    Regularni korisnici mogu poslati zahtev za unapređenjem naloga. Admin ima mogućnost da odobri zahtev, pa korisnik postaje VIP.
    """
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    motivation = models.TextField()
