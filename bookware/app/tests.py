from math import floor

from django.contrib.auth import authenticate
from django.contrib.auth.password_validation import validate_password

from django.core.exceptions import ValidationError
from selenium.common import NoSuchElementException
from selenium.webdriver.support.ui import Select

from django.contrib.staticfiles.testing import StaticLiveServerTestCase
from django.test import TestCase
from django.urls import reverse
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

from app.models import User, List
from app import read_books_list
from app.models import User, Book, Review, VipRequest, ReviewReport, InList


# Create your tests here.

class ProfileTest(TestCase):

    def test_user_is_authenticated(self):
        User.objects.create_user(username='test', password='thisismypass', email='test@test.com', nickname='Test')
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.get(reverse('profile'))

        self.assertEqual(response.status_code, 200)

    def test_user_not_authenticated(self):
        response = self.client.get(reverse('profile'))

        self.assertRedirects(response, reverse('signin'))

    def tearDown(self):
        self.client.logout()

class UpdateUserTest(TestCase):

    def setUp(self):
        self.existing_user = User.objects.create_user(username='exists', password='exists123', email='exists@test.com', nickname='Exists')
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com', nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('update_user'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_valid_data(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        new_username, new_email, new_nickname = 'newtest', 'new@test.com', 'NewTest'

        response = self.client.post(reverse('update_user'), data={
            'username' : new_username,
            'email' : new_email,
            'nickname' : new_nickname,
        })

        self.assertEqual(response.status_code, 200)

        self.user.refresh_from_db()
        self.assertEqual(self.user.username, new_username)
        self.assertEqual(self.user.email, new_email)
        self.assertEqual(self.user.nickname, new_nickname)

    def test_existing_username(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        new_username, new_email, new_nickname, new_icon = self.existing_user.username, 'new@test.com', 'NewTest', r'profile_icons/testimage_et7NZJS.png'

        response = self.client.post(reverse('update_user'), data={
            'username': new_username,
            'email': new_email,
            'nickname': new_nickname,
            'icon': new_icon
        })

        self.assertEqual(response.status_code, 400)

    def tearDown(self):
        self.client.logout()

class ChangePasswordTest(TestCase):

    def setUp(self):
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com', nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('change_password'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_valid_data(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'thisismypass'
        new_pass = 'thisismynewpass'

        response = self.client.post(reverse('change_password'), data={
            'current' : current_pass,
            'new1' : new_pass,
            'new2' : new_pass
        })

        self.assertEqual(response.status_code, 200)

        self.user.refresh_from_db()
        self.assertEqual(self.user, authenticate(username=self.user.username, password=new_pass))

    def test_invalid_current_pass(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'incorrect_password'
        new_pass = 'thisismynewpass'

        response = self.client.post(reverse('change_password'), data={
            'current': current_pass,
            'new1': new_pass,
            'new2': new_pass
        })

        self.assertEqual(response.status_code, 400)

    def test_pass_not_matching(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'thisismypass'
        new_pass = 'thisismynewpass'

        response = self.client.post(reverse('change_password'), data={
            'current': current_pass,
            'new1': new_pass + "mistake",
            'new2': new_pass
        })

        self.assertEqual(response.status_code, 400)

    def test_new_pass_is_old_pass(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'thisismypass'
        new_pass = current_pass

        response = self.client.post(reverse('change_password'), data={
            'current': current_pass,
            'new1': new_pass,
            'new2': new_pass
        })

        self.assertEqual(response.status_code, 400)

    def test_pass_not_validated(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'thisismypass'
        new_pass = '1'

        response = self.client.post(reverse('change_password'), data={
            'current': current_pass,
            'new1': new_pass,
            'new2': new_pass
        })

        self.assertEqual(response.status_code, 400)


        with self.assertRaises(ValidationError):
            validate_password(new_pass, user=self.user)

    def tearDown(self):
        self.client.logout()

class VipRequestTest(TestCase):

    def setUp(self):
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com', nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('vip_request'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_request_sent(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('vip_request'), data={
            'message' : ""
        })

        self.assertEqual(response.status_code, 200)

        self.assertTrue(VipRequest.objects.filter(user=self.user).exists())

    def tearDown(self):
        self.client.logout()

class AddReviewTest(TestCase):

    def setUp(self):
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')
        self.site_id = 'EvqJCGeqKhsC'

    def test_get_method(self):
        response = self.client.get(reverse('add_review', args=[self.site_id]))

        self.assertRedirects(response, reverse('book_details', args=[self.site_id]), fetch_redirect_response=False)

    def test_no_rating_given(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('add_review', args=[self.site_id]), data={
            'comment': "I like it."
        })

        self.assertEqual(response.status_code, 400)

    def test_review_posted_and_book_created(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('add_review', args=[self.site_id]), data={
            'rating' : 3,
            'comment' : "I like it."
        })

        self.assertRedirects(response, reverse('book_details', args=[self.site_id]), fetch_redirect_response=False)
        book = Book.objects.filter(site_id=self.site_id)
        self.assertTrue(book.exists())
        book = book.get()
        self.assertTrue(Review.objects.filter(user=self.user, book=book).exists())

    def test_review_posted_and_book_exists(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id=self.site_id)

        response = self.client.post(reverse('add_review', args=[book.site_id]), data={
            'rating': 3,
            'comment': "I like it."
        })

        self.assertRedirects(response, reverse('book_details', args=[book.site_id]), fetch_redirect_response=False)
        self.assertTrue(Review.objects.filter(user=self.user, book=book).exists())

    def test_review_changed(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id=self.site_id)
        original_comment, original_rating = "I like it.", 3
        review =  Review.objects.create(user=self.user, book=book, comment=original_comment, rating=original_rating)

        new_comment, new_rating = "I like it more!", 4

        response = self.client.post(reverse('add_review', args=[book.site_id]), data={
            'rating' : new_rating,
            'comment' : new_comment,
        })

        self.assertRedirects(response, reverse('book_details', args=[book.site_id]), fetch_redirect_response=False)
        review.refresh_from_db()
        self.assertNotEqual(review.comment, original_comment)
        self.assertNotEqual(review.rating, original_rating)

    def test_review_exists_another_edition(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id=self.site_id)
        original_comment, original_rating = "I like it.", 3
        another_edition_site_id = 's1gVAAAAYAAJ'
        another_edition_book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id=another_edition_site_id)
        review = Review.objects.create(user=self.user, book=another_edition_book, comment=original_comment, rating=original_rating)

        new_comment, new_rating = "I like it more!", 4

        response = self.client.post(reverse('add_review', args=[book.site_id]), data={
            'rating': new_rating,
            'comment': new_comment,
        })

        self.assertRedirects(response, reverse('book_details', args=[book.site_id]), fetch_redirect_response=False)
        review.refresh_from_db()
        self.assertNotEqual(review.comment, original_comment)
        self.assertNotEqual(review.rating, original_rating)

    def tearDown(self):
        self.client.logout()

class ReportReviewTest(TestCase):

    def setUp(self):
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')
        self.book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id='EvqJCGeqKhsC')
        self.review = Review.objects.create(user=self.user, book=self.book, comment="It's ok.", rating=3)

    def test_get_method(self):
        response = self.client.get(reverse('report_review', args=[self.review.id]))

        self.assertRedirects(response, reverse('book_details', args=[self.review.book.site_id]), fetch_redirect_response=False)

    def test_description_not_given(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('report_review', args=[self.review.id]), data={})

        self.assertEqual(response.status_code, 400)

    def test_report_sent(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        report_description = "Rude comment!"
        response = self.client.post(reverse('report_review', args=[self.review.id]), data={
            'description' : report_description
        })

        self.assertRedirects(response, reverse('book_details', args=[self.review.book.site_id]), fetch_redirect_response=False)

        report = ReviewReport.objects.filter(user=self.user, review=self.review, description=report_description)
        self.assertTrue(report.exists())

    def tearDown(self):
        self.client.logout()

class LikeReviewTest(TestCase):
    def setUp(self):
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')
        self.book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen', site_id='EvqJCGeqKhsC')
        self.review = Review.objects.create(user=self.user, book=self.book, comment="It's ok.", rating=3)

    def test_get_method(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.get(reverse('like_review', args=[self.review.id]))

        self.assertEqual(response.status_code, 400)

    def test_user_not_auth(self):
        response = self.client.post(reverse('like_review', args=[self.review.id]))

        self.assertEqual(response.status_code, 403)

    def test_review_does_not_exist(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('like_review', args=[0]))

        self.assertEqual(response.status_code, 404)

    def test_review_liked(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        curr_likes = self.review.num_of_likes

        response = self.client.post(reverse('like_review', args=[self.review.id]))

        self.review.refresh_from_db()
        self.assertEqual(curr_likes + 1, self.review.num_of_likes)

    def test_review_disliked(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        curr_likes = self.review.num_of_likes

        self.client.post(reverse('like_review', args=[self.review.id]))

        response = self.client.post(reverse('like_review', args=[self.review.id]))

        self.review.refresh_from_db()
        self.assertEqual(curr_likes, self.review.num_of_likes)

    def tearDown(self):
        self.client.logout()

# Selenium Web Driver tests


class SeleniumAddBookToList(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/lists"

    def tearDown(self):
        self.browser.close()

    def test_unregistered(self):
        response = self.client.get(reverse('lists'))
        self.assertEquals(response.status_code, 302)

    def test_registered(self):
        #napravi korisnika
        user = User.objects.create(username='korisnik')
        user.type = 1
        user.set_password('lozinkica')
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.save()

        self.browser.get(self.appUrl)

        username = self.browser.find_element(By.NAME, 'username')
        username.send_keys("korisnik")
        password = self.browser.find_element(By.NAME, 'password')
        password.send_keys("lozinkica")
        submit = self.browser.find_element(By.ID, 'sign-in-button')
        submit.click()
        time.sleep(3)

        profile = self.browser.find_element(By.ID, 'profile-link')
        profile.click()
        time.sleep(3)

        lists_button = self.browser.find_element(By.ID, 'list-button')
        lists_button.click()
        time.sleep(3)

        list_names = self.browser.find_elements(By.CLASS_NAME, 'list-name')
        self.assertEquals(len(list_names), 3)

        expected_names = ["Read", "Reading", "Want to read"]
        for i, name in enumerate(list_names):
            self.assertEquals(name.text, expected_names[i])

    def test_vip(self):
        #napravi korisnika
        user = User.objects.create(username='korisnik')
        user.type = 2
        user.set_password('lozinkica')
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.save()

        self.browser.get(self.appUrl)

        username = self.browser.find_element(By.NAME, 'username')
        username.send_keys("korisnik")
        password = self.browser.find_element(By.NAME, 'password')
        password.send_keys("lozinkica")
        submit = self.browser.find_element(By.ID, 'sign-in-button')
        submit.click()
        time.sleep(3)

        profile = self.browser.find_element(By.ID, 'profile-link')
        profile.click()
        time.sleep(3)

        lists_button = self.browser.find_element(By.ID, 'list-button')
        lists_button.click()
        time.sleep(3)

        #ovde dodaj potrazi dugme za dodavanje liste
        add_list_button = self.browser.find_element(By.CLASS_NAME, 'add-list')

        list_names = self.browser.find_elements(By.CLASS_NAME, 'list-name')
        self.assertEquals(len(list_names), 3)

        expected_names = ["Read", "Reading", "Want to read"]
        for i, name in enumerate(list_names):
            self.assertEquals(name.text, expected_names[i])




class SeleniumProfile(StaticLiveServerTestCase):

    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + reverse('index')

        self.username = 'test'
        self.password = 'thisismypass'
        self.user = User.objects.create_user(username=self.username, password=self.password, email='test@test.com',
                                             nickname='Test')

    def test_user_data_display(self):
        self.browser.get(self.appUrl)

        try:
            logout_button = self.browser.find_element(By.CSS_SELECTOR, 'a[href="/logout/"]')
            logout_button.click()
        except NoSuchElementException:
            pass # nije bio prijavljen

        time.sleep(3)

        login_button = self.browser.find_element(By.CSS_SELECTOR, 'a[href="/signin/"]')
        login_button.click()

        time.sleep(3)

        username_field = self.browser.find_element(By.ID, 'id_username')
        username_field.send_keys(self.username)
        password_field = self.browser.find_element(By.ID, 'id_password')
        password_field.send_keys(self.password)

        sign_in = self.browser.find_element(By.ID, 'sign-in-button')
        sign_in.click()

        time.sleep(8)

        profile_button = self.browser.find_element(By.CSS_SELECTOR, 'a[href="/profile/"]')
        profile_button.click()

        time.sleep(3)

        nickname = self.browser.find_element(By.ID, 'user-nickname')
        username = self.browser.find_element(By.ID, 'user-username')
        email = self.browser.find_element(By.ID, 'user-email')

        self.assertEqual(nickname.text, self.user.nickname)
        self.assertEqual(username.text, self.user.username)
        self.assertEqual(email.text, self.user.email)

        level = self.browser.find_element(By.ID, 'level-progress').find_element(By.XPATH,'..').find_element(By.TAG_NAME, 'h3')

        import re
        match = re.search(r"(\d+)$", level.text)

        self.assertEqual(int(match.group(1)), floor(InList.objects.filter(list__user=self.user, list__name=read_books_list).count() / 3))

    def tearDown(self):
        self.browser.close()

class SeleniumAddReview(StaticLiveServerTestCase):

    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + reverse('index')

        self.username = 'test'
        self.password = 'thisismypass'
        self.user = User.objects.create_user(username=self.username, password=self.password, email='test@test.com',
                                             nickname='Test')

    def test_add_review(self):
        self.browser.get(self.appUrl)

        try:
            logout_button = self.browser.find_element(By.CSS_SELECTOR, 'a[href="/logout/"]')
            logout_button.click()
        except NoSuchElementException:
            pass # nije bio prijavljen

        time.sleep(3)

        login_button = self.browser.find_element(By.CSS_SELECTOR, 'a[href="/signin/"]')
        login_button.click()

        time.sleep(3)

        username_field = self.browser.find_element(By.ID, 'id_username')
        username_field.send_keys(self.username)
        password_field = self.browser.find_element(By.ID, 'id_password')
        password_field.send_keys(self.password)

        sign_in = self.browser.find_element(By.ID, 'sign-in-button')
        sign_in.click()

        time.sleep(8)

        self.browser.get(self.live_server_url + reverse('book_details', args=['oQeTzgEACAAJ']))

        time.sleep(4)

        write_review_button = self.browser.find_element(By.ID, 'toggleReviewBtn')
        write_review_button.click()

        time.sleep(0.2)

        rating_dropdown = self.browser.find_element(By.ID, 'rating')
        select = Select(rating_dropdown)
        select.select_by_value('2')

        comment  = self.browser.find_element(By.ID, 'comment')
        comment.send_keys("I don't see the point...")

        submit_review = self.browser.find_element(By.ID, 'reviewFormContainer').find_element(By.CSS_SELECTOR, 'button[type="submit"]')
        submit_review.click()

        time.sleep(3)

        reviews = self.browser.find_elements(By.CSS_SELECTOR, 'div.review-user')

        review_exists = False
        for review in reviews:
            nickname = review.find_element(By.ID, 'user-nickname').text.strip()

            if nickname == self.user.nickname:
                review_exists = True
                break

        self.assertTrue(review_exists)

    def tearDown(self):
        self.browser.close()