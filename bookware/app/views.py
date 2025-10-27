# Milica Đurđević   -   0049/22
# Stevan Vugdelija  -   0096/22
# Teodora Lazarević -   0136/22

import random
import django.contrib.auth
from django.contrib.auth import login, authenticate
from django.contrib.auth.forms import AuthenticationForm
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
from django.http import JsonResponse
from django.shortcuts import render, redirect
import requests
from django.db.models import Avg
from django.views.decorators.csrf import csrf_exempt
from django.contrib import messages
from math import floor
from app import form_labels, default_lists, read_books_list, want_to_read_books_list, reading_books_list
from app.forms import UserCreationForm, ForgottenPasswordForm

from app.helper_functions import get_book_by_id, get_book_rating, delete_book_if_not_in_use, \
    get_book_reviews
from app.models import Book, Review, ReviewReport, Like, User, VipRequest, List, InList


# Create your views here.

admin = False

def signin(request):
    """
    **Opis:**

    Pogled za prijavu korisnika. Ako je korisnik već prijavljen ili se uspešno prijavio, preusmerava ga na početnu stranicu. Pored toga, korisnik može odabrati opciju za zaboravljenu lozinku ili registraciju.

    **Template**

    :template: `../../../signin`

    """
    if request.user.is_authenticated:
        return redirect('index')

    if request.method == 'POST':
        form = AuthenticationForm(data=request.POST)
        if form.is_valid():
            user = form.get_user()
            login(request, user)
            if user.type == 3:
                global admin
                admin = True
            return redirect('index')
    else:
        form = AuthenticationForm()

    return render(request, 'signin.html', {'form': form, 'form_labels': form_labels})


def register(request):
    """
    **Opis:**

    Pogled za registraciju korisnika. Korisnik se nakon registracije preusmerava na početnu stranicu.

     **Template**

    :template: `../../../register`

    """
    if request.method == 'POST':
        form = UserCreationForm(request.POST)
        if form.is_valid():
            user = form.save()

            for list_name in default_lists: # kreira podrazumevane liste
                List.objects.create(name=list_name, user=user, default_list=True)

            login(request, user)
            return redirect('index')
        # else:
        #     print(form.errors)
    else:
        form = UserCreationForm()

    return render(request, 'register.html', {'form': form, 'form_labels': form_labels})


def logout(request):
    """
    **Opis:**

    Pogled za odjavu korisnika. Korisnik se preusmerava na stranicu za prijavu.
    """
    global admin
    admin = False
    django.contrib.auth.logout(request)
    return redirect('signin')


def profile(request):
    """
    **Opis:**

    Pogled za pregled profila korisnika. Može pregledati i izmeniti svoje podatke, kao i otvoriti pregled svojih listi.

     **Template**

    :template: `../../../profile`

    """
    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.user.is_authenticated:
        already_sent = VipRequest.objects.filter(user_id=request.user.id)
        return render(request, 'profile.html', {"already_sent": already_sent})
    return redirect('signin')


def index(request):
    """
    **Opis:**

    Pogled za početnu stranicu. Prikazuje izbor knjiga iz više različitih žanrova. Korisnik može koristiti pretragu da nađe željenu knjigu.

     **Template**

    :template: `../../..//`

    """
    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")


    #api_key = "AIzaSyBtOuUbexvbP9dQpOBmmxazHMxLuII6zKM"
    #api_key = "AIzaSyDjYoCKvt0xPbMEdjuwTxKG333aWdGNc0U"
    #api_key ="AIzaSyDbDnGWtRHBCDvLU_RFZtR0-bVDLQt6xHM"
    api_key = "AIzaSyAKny3KN39lB0HQ0M0kO4wuB2ShuBkMaME"

    query = request.GET.get("q")

    # ako korisnik nije pretrazio – prikazi 5 zanrova
    if not query:
        genres = ["romance", "classics", "horror", "science", "fantasy"]
        genre_books = {}

        for genre in genres:
            url = f"https://www.googleapis.com/books/v1/volumes?q=subject:{genre}&maxResults=12&key={api_key}"
            response = requests.get(url)
            data = response.json()

            books = []
            for item in data.get("items", []):
                volume_info = item.get("volumeInfo", {})
                books.append({
                    "id": item.get("id"),
                    "title": volume_info.get("title", "N/A"),
                    "author": ", ".join(volume_info.get("authors", ["Nepoznat"])[:2]),
                    "description": volume_info.get("description", "")[:200] + "...",
                    "image": volume_info.get("imageLinks", {}).get("thumbnail", ""),
                })
            genre_books[genre] = books

        return render(request, "index.html", {"genre_books": genre_books, "query": ""})

    # ako korisnik jeste pretrazivao – ponasaj se kao ranije
    else:
        url = f"https://www.googleapis.com/books/v1/volumes?q={query}&maxResults=12&key={api_key}"
        response = requests.get(url)
        data = response.json()

        books = []
        for item in data.get("items", []):
            volume_info = item.get("volumeInfo", {})
            image = volume_info.get("imageLinks", {}).get("thumbnail", "")

            if not image:
                continue

            books.append({
                "id": item.get("id"),
                "title": volume_info.get("title", "N/A"),
                #uzimamo dva autora zbog preglednosti
                "author": ", ".join(volume_info.get("authors", ["Nepoznat"])[:2]),
                "description": volume_info.get("description", "")[:200] + "...",
                "image": volume_info.get("imageLinks", {}).get("thumbnail", ""),
            })
        return render(request, "index.html", {"books": books, "query": query})


def admin_report(request):
    """
    **Opis:**

    Pogled za pregled prijava recenzija. Dostupan samo administratorima. Administrator može obrisati ili ignorisati prijavljene recenzije.

     **Template**

    :template: `../../../report`

    """
    empty = ""
    if not admin and not request.user.is_staff:
        return redirect("index")
    if request.method == "POST":
        action = request.POST.get("action")
        report_id = request.POST.get("id")
        report = ReviewReport.objects.get(id=report_id)
        review = report.review
        if action == "delete":
            Review.objects.filter(id=review.id).delete()
            ReviewReport.objects.filter(id=report_id).delete()
            messages.success(request, "Review successfully deleted.")
        elif action == "ignore":
            ReviewReport.objects.filter(id=report_id).delete()
            messages.info(request, "Report ignored.")
    reports = ReviewReport.objects.all()
    if len(reports)==0:
        empty = "There are no review reports at this time"
    return render(request, 'admin_report.html', {"reports":reports, "empty":empty})


def admin_request(request):
    """
    **Opis:**

    Pogled za pregled zahteva za unapređenjem naloga. Dostupan samo administratorima. Administrator može odobriti ili odbiti unapređenje.

    **Template**

    :template: `../../../request`

    """
    empty = ""
    if not admin and not request.user.is_staff:
        return redirect("index")
    if request.method == "POST":
        action = request.POST.get("action")
        request_id = request.POST.get("id")
        r = VipRequest.objects.get(id=request_id)
        user = r.user

        if action == "approve":
            user.type = 2
            user.save()
            VipRequest.objects.filter(user_id=user.id).delete()
            messages.success(request, f"User {user.username} has been promoted to VIP.")
        elif action == "deny":
            VipRequest.objects.filter(user_id=user.id).delete()
            messages.info(request, f"VIP request from {user.username} has been denied.")
    requests = VipRequest.objects.all()
    if len(requests) == 0:
        empty = "There are no VIP requests"
    return render(request, 'admin_request.html', {"requests": requests, "empty": empty})


def lists(request):
    """
    **Opis:**

    Pogled za pregled listi korisnika. Ako korisnik nije prijavljen, preusmerava ga na prijavu. Inače, prikazuje liste koje korisnik ima.

    **Template**

    :template: `../../../lists`

    """
    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.user.is_authenticated:
        current_list = List.objects.filter(user=request.user).first()
        if current_list is None:
            return redirect('index')
        return redirect('lists_view', list_name=current_list.name)
    return redirect('signin')


def lists_view(request, list_name):
    """
    **Opis:**

    Pogled za prikaz određene liste korisnika. Ako korisnik nije prijavljen, preusmerava ga na prijavu. Ako lista sa traženim imenom postoji, prikazuje se njen sadržaj. Korisnik može uklanjati knjige iz liste, i dodati novu listu.

    **Template**

    :template: `../../../lists`

    """
    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.user.is_authenticated:
        lists = List.objects.filter(user=request.user)
        if lists is None:
            return redirect('index')

        current_list = lists.filter(name=list_name)
        if current_list is None:
            return redirect('index')
        current_list=current_list.get()
        in_list_elements = InList.objects.filter(list=current_list)

        return render(request, 'lists.html', { "lists" : lists, "current_list" : current_list, "in_list_elements": in_list_elements })
    return redirect('signin')


def forgotten_password(request):
    """
    **Opis:**

    Pogled za povratak zaboravljene lozinke. Ako korisnik unese validnu tajnu reč, sistem će mu dodeliti novu lozinku koju može koristiti za pristup nalogu.

    **Template**

    :template: `../../../forgotten_password`

    """
    error = ""
    success = ""
    if request.method == "POST":
        form = ForgottenPasswordForm(request.POST)
        if form.is_valid():
            username = form.cleaned_data["username"]
            info = form.cleaned_data["private_information"]
            user = User.objects.filter(username=username)
            if not user:
                error = "A user with this username doesn't exist"
                return render(request, 'forgotten_password.html', {'form': form, "error": error, "success": success})
            user = User.objects.get(username=username)
            if user.private_information != info:
                error = "This information isn't valid for this user"
                return render(request, 'forgotten_password.html', {'form': form, "error": error, "success": success})
            code = int(random.random()*89999999+10000000)
            user.set_password(str(code))
            user.save()
            success = "Your new password is " + str(code) + " you can use it to sign in and change your password to a new one."
            return render(request, 'forgotten_password.html', {'form': form, "error": error, "success": success})
        return 0
    form = ForgottenPasswordForm()
    return render(request, 'forgotten_password.html', {'form': form, "error": error, "success": success})


def book_details(request, book_id):
    """
    **Opis:**

    Pogled za pregled knjige. Koristi id koji nudi Google Book API kao parametar funkcije. Mogu se videti podaci o knjizi, ocene drugih korisnika i može se dodati u neku od listi korisnika, ako je korisnik prijavljen.

    **Template**

    :template: `../../../book/1`

    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    data, volume_info, short_description = get_book_by_id(book_id)

    first_author = volume_info.get("authors", ["Unknown"])[0]
    reviews = get_book_reviews(volume_info.get("title", "N/A"), first_author)

    books = Book.objects.filter(title=volume_info.get("title", "N/A"), author__contains=first_author)
    book_rating = books.aggregate(avg=Avg("average_rating"))["avg"]
    book_rating = round(book_rating, 2) if book_rating else "N/A"

    book = {
        "id": data.get("id"),
        "title": volume_info.get("title", "N/A"),
        "author": ", ".join(volume_info.get("authors", ["Unknown"])),
        "description": short_description,
        "year": volume_info.get("publishedDate", "Unknown"),
        "rating": book_rating,
        "image": volume_info.get("imageLinks", {}).get("thumbnail", ""),
        "num_of_pages": volume_info.get("pageCount", "Unknown"),
        "categories": ", ".join(volume_info.get("categories", [])),
    }

    lists = List.objects.filter(user=request.user) if request.user.is_authenticated else []
    reviews_with_levels = []
    for review in reviews:
        reviews_with_levels.append({"review": review, "level": floor(review.user.read_books/3)})

    sort_option = request.GET.get("sort")
    if sort_option == "level":
        reviews_with_levels.sort(key=lambda r: r["level"], reverse=True)
    elif sort_option == "likes":
        reviews_with_levels.sort(key=lambda r: r["review"].num_of_likes, reverse=True)

    return render(request, "book_details.html", {"book": book, "lists": lists, "reviews": reviews_with_levels})


def add_book_to_list(request):
    """
    **Opis:**

    Pogled za dodavanje knjige u listu. Iz post zahteva uzima listu i knjigu koja se dodaje. Ne može dodati već postojeće izdanje u listu.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if not request.user.is_authenticated or request.method != "POST":
        book_id = request.POST.get("book_id", None)

        if book_id is None:
            return redirect('index')
        return redirect('book_details', book_id=book_id)

    list_id = request.POST.get('list_id')
    book_id = request.POST.get('book_id')

    current_list = List.objects.filter(id=list_id).get()

    if InList.objects.filter(list=current_list).filter(book__site_id=book_id).exists():
        return redirect('lists_view', list_name=current_list.name)

    book = Book.objects.filter(site_id=book_id)
    if book.exists():
        book = book.get()
    else:
        _, volume_info, short_description = get_book_by_id(book_id)

        book_rating = get_book_rating(volume_info.get("title", "N/A"), volume_info.get("authors", ["Nepoznat"][0]))

        book = Book.objects.create(site_id=book_id,
                                    title=volume_info.get("title", "N/A"),
                                    author=", ".join(volume_info.get("authors", ["Nepoznat"])),
                                    description=short_description,
                                    image=volume_info.get("imageLinks", {}).get("thumbnail", ""),
                                    average_rating=book_rating if book_rating != -1 else 0)

    InList.objects.create(list=current_list, book_id=book.id)

    if current_list.name == read_books_list:
        request.user.read_books += 1
        request.user.save()

    return redirect('lists_view', list_name=current_list.name)


def remove_book_from_list(request):
    """
    **Opis:**


    Pogled za dodavanje knjige u listu. Iz post zahteva uzima listu i knjigu koja se uklanja. Ako knjiga više nije u upotrebi, uklanja je iz sistema.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if not request.user.is_authenticated or request.method != "POST":
        list_id = request.POST.get("list_id", None)

        if list_id is None:
            return redirect('index')
        return redirect('lists_view', list_name=List.objects.get(id=list_id).name)

    list_id, book_id = request.POST.get('list_id'), request.POST.get('book_id')

    InList.objects.filter(list_id=list_id).filter(book_id=book_id).delete()

    if List.objects.get(id=list_id).name == read_books_list:
        request.user.read_books -= 1
        request.user.save()

    delete_book_if_not_in_use(book_id)

    return redirect('lists_view', list_name=List.objects.filter(id=list_id).get().name)


def move_book(request):
    """
    **Opis:**


    Pogled za premeštanje knjige između podrazumevanih listi. Iz post zahteva uzima knjigu, i listu iz koje se prebacuje.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if not request.user.is_authenticated or request.method != "POST":
        list_id = request.POST.get("list_id", None)

        if list_id is None:
            return redirect('index')
        return redirect('lists_view', list_name=List.objects.get(id=list_id).name)

    src_list_id = request.POST.get('list_id')
    book_id = request.POST.get('book_id')

    if List.objects.get(id=src_list_id).name == want_to_read_books_list:
        dst_list_id = List.objects.filter(user_id=request.user.id, name=reading_books_list).get().id
    else:
        dst_list_id = List.objects.filter(user_id=request.user.id, name=read_books_list).get().id

    if InList.objects.filter(list_id=dst_list_id, book_id=book_id).exists():
        InList.objects.filter(list_id=dst_list_id, book_id=book_id).delete()

    InList.objects.create(list_id=dst_list_id, book_id=book_id)
    InList.objects.filter(list_id=src_list_id, book_id=book_id).delete()

    if List.objects.get(id=dst_list_id).name == read_books_list:
        request.user.read_books = InList.objects.filter(list_id=dst_list_id).count()
        request.user.save()

    return redirect('lists_view', list_name=List.objects.get(id=dst_list_id).name)


def add_list(request):
    """
    **Opis:**

    Pogled za kreiranje liste. Iz post zahteva uzima naziv liste koja se kreira. Ako već ima listu sa datim imenom, korisnik se preusmerava na postojeću listu.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if not request.user.is_authenticated or request.method != "POST" or request.user.type == User.UserType.REGULAR:
        return redirect('lists')

    list_name = request.POST.get('list_name')

    if not List.objects.filter(user_id=request.user.id).filter(name=list_name).exists():
        List.objects.create(name=list_name, user_id=request.user.id)

    return redirect('lists_view', list_name=list_name)


def remove_list(request):
    """
    **Opis:**

    Pogled za uklanjanje liste. Iz post zahteva uzima lista koja se uklanja.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if not request.user.is_authenticated or request.method != "POST":
        return redirect('lists')

    list_id = request.POST.get('list_id')

    for entry in InList.objects.filter(list_id=list_id):
        book_id = entry.book_id
        entry.delete()
        delete_book_if_not_in_use(book_id)

    List.objects.filter(id=list_id).delete()

    messages.success(request, f'List was successfully deleted.')
    current_list_id = request.POST.get('current_list_id')

    if current_list_id == list_id:
        return redirect('lists')
    return redirect('lists_view', list_name=List.objects.get(id=current_list_id).name)


def update_user(request):
    """
    **Opis:**

    Pogled za izmenu podataka korisnika. Iz post zahteva uzima podatke, i za uneta polja menja odgovarajuće podatke korisnika.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.method == "POST":
        username = request.POST.get("username")
        nickname = request.POST.get("nickname")
        email = request.POST.get("email")
        icon = request.FILES.get("icon")

        if (username):
            #proveri da li vec postoji u bazi
            existing = User.objects.filter(username=username)
            if (existing):
                #vrati poruku o tome da je neuspesno
                return JsonResponse({"error": "This username is already taken."}, status=400)

        #ovde izvrsi izmene za sve sto je navedeno
        user = request.user
        if (username): user.username = username
        if (nickname): user.nickname = nickname
        if (email): user.email = email
        if (icon): user.icon = icon
        user.save()

        return JsonResponse({"success":""})
    return redirect('profile')


def change_password(request):
    """
    **Opis:**

    Pogled za izmenu lozinke korisnika. Iz post zahteva uzima trenutnu i novu lozinku. Ako je nova lozinka validna, postaje nova lozinka korisnika.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if (request.method == "POST"):
        current = request.POST.get("current")
        new1 = request.POST.get("new1")
        new2 = request.POST.get("new2")

        if not current or not new1 or not new2:
            return JsonResponse({"error": "All fields are mandatory."}, status=400)

        user = authenticate(username=request.user.username, password=current)

        if not user:
            return JsonResponse({"error": "Current password is invalid."}, status=400)

        if new1 != new2:
            return JsonResponse({"error": "New passwords don't match."}, status=400)

        if new1 == current:
            return JsonResponse({"error": "New password can't be the same as the current."}, status=400)

        try:
            validate_password(new1, user=request.user)
        except ValidationError as e:
            return JsonResponse({"error": e.messages[0]}, status=400)

        user.set_password(new1)
        user.save()

        return JsonResponse({"success":""})
    return redirect('profile')


def vip_request(request):
    """
    **Opis:**

    Pogled za slanje zahteva za unapređenje naloga. Korisnik unosi poruku koja je namenjena administratoru sistema.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.method == "POST":
        msg = request.POST.get("message")
        request = VipRequest.objects.create(motivation = msg, user = request.user)
        request.save()
        return JsonResponse({"success":""})
    return redirect('profile')


def add_review(request, book_id):
    """
    **Opis:**

    Pogled za dodavanje recenzije knjige. Korisnik je popunio formu i objavio recenziju. Ako već ima ocenu za datu knjigu, ta ocena se menja.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    if request.method != "POST":
        return redirect("book_details", book_id=book_id)

    rating = request.POST.get("rating")
    comment = request.POST.get("comment", "").strip()

    if not rating:
        return JsonResponse({"error": "Rating is required."}, status=400)

    book = Book.objects.filter(site_id=book_id).first()
    if not book: #nema u nasoj bazi tog izdanja
        try:
            data, volume_info, short_description = get_book_by_id(book_id)
            #uzima ocenu iz nekog drugog izdanja
            book_rating = get_book_rating(
                volume_info.get("title", "N/A"),
                volume_info.get("authors", ["Unknown"])[0]
            )

            book = Book.objects.create(
                site_id=data.get("id"),
                title=volume_info.get("title", "N/A"),
                author=", ".join(volume_info.get("authors", ["Unknown"])),
                description=short_description,
                image=volume_info.get("imageLinks", {}).get("thumbnail", ""),
                average_rating=book_rating if book_rating != -1 else 0,
            )
        except Exception as e:
            return JsonResponse({"error": f"Failed to fetch book info: {str(e)}"}, status=500)

    #ako je korisnik vec ocenio to izdanje
    existing_review = Review.objects.filter(user=request.user, book=book).first()
    if existing_review:
        existing_review.rating = rating
        existing_review.comment = comment
        existing_review.save()
    else:
        #da li je ocenio neko drugo izdanje, ista knjiga
        first_author = book.author.split(", ")[0]
        review_other_editions = Review.objects.filter(
            user = request.user,
            book__title = book.title,
            book__author__icontains = first_author,
        ).first()

        if review_other_editions:
            review_other_editions.rating = rating
            review_other_editions.comment = comment
            review_other_editions.save()
        else:
            #ako nije, novi review
            Review.objects.create(
                user=request.user,
                book=book,
                rating=rating,
                comment=comment
            )

    first_author = book.author.split(", ")[0]
    all_books = Book.objects.filter(title=book.title, author__contains=first_author)
    avg_rating = Review.objects.filter(book__in=all_books).aggregate(avg=Avg("rating"))["avg"] or 0
    avg_rating_rounded = round(avg_rating, 2)
    all_books.update(average_rating=avg_rating_rounded)

    return redirect("book_details", book_id=book_id)


def report_review(request, review_id):
    """
    **Opis:**

    Pogled za prijavu recenzije. Korisnik je prijavio recenziju iz pregleda knjiga. Čuva se i uneti komentar korisnika.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")

    review = Review.objects.get(id=review_id)

    if request.method == "POST":
        description = request.POST.get("description", "").strip()

        if not description:
            return JsonResponse({"error": "Description is required."}, status=400)

        ReviewReport.objects.create(
            user=request.user,
            review=review,
            description=description
        )

        review_reported = Review.objects.get(id=review_id)
        review_reported.num_of_reports+=1
        review_reported.save()

        return redirect("book_details", book_id=review.book.site_id)
    return redirect("book_details", book_id=review.book.site_id)


@csrf_exempt
def like_review(request, review_id):
    """
    **Opis:**

    Pogled za funkcionalnost sviđanja recenzije. Korisnik je pritisnuo dugme za sviđanje. Mora biti prijavljen za uspešno izvršavanje operacije. Ako je već označio da mu se recenzija sviđa, onda mu se sviđanje uklanja, inače označava da mu se recenzija sviđa.
    """

    global admin
    if admin or (request.user.is_authenticated and request.user.type == 3):
        admin = True
        return redirect("admin_request")


    if not request.user.is_authenticated:
        return JsonResponse({"error": "You must be logged in to like a review."}, status=403)

    if request.method != "POST":
        return JsonResponse({"error": "Invalid request."}, status=400)

    try:
        review = Review.objects.get(id=review_id)
    except Review.DoesNotExist:
        return JsonResponse({"error": "Review not found."}, status=404)

    # Proveri da li je korisnik već lajkovao
    existing_like = Like.objects.filter(review=review, user=request.user).first()
    if existing_like:
        # Ako već postoji lajk — ukloni ga
        existing_like.delete()
        review.num_of_likes -= 1
        review.save()
        return JsonResponse({"success": "Like removed."})

    # Ako nije lajkovao, dodaj
    Like.objects.create(review=review, user=request.user)
    review.num_of_likes += 1
    review.save()

    return JsonResponse({"success": "Liked successfully."})


