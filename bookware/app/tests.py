from math import floor
from bs4 import BeautifulSoup
from django.contrib.auth import authenticate
from django.contrib.auth.password_validation import validate_password
from django.core.exceptions import ValidationError
from selenium.common import NoSuchElementException
from selenium.webdriver.support.ui import Select
from app.models import User, Book, Review, VipRequest, ReviewReport, InList
from django.contrib.staticfiles.testing import StaticLiveServerTestCase
from django.test import TestCase
from django.urls import reverse
from selenium import webdriver
from selenium.webdriver.common.by import By
import time

from app.models import User, List
from app import read_books_list
from app.models import User, Book, Review, VipRequest, ReviewReport, InList

from django.test import TestCase, Client
from app.models import User, List, VipRequest, ReviewReport, Review, Book
from django.urls import resolve, reverse

from app.views import logout


# Create your tests here.

class TestSignin(TestCase):
    def setUp(self):
        user = User.objects.create_user(username='testUser', password='passwordTest')
        user.save()
        self.client=Client()

    def test_signin_success(self):
        """Sign in successful, valid credentials, redirect to index page"""
        response = self.client.post(reverse('signin'), {'username': 'testUser', 'password': 'passwordTest'})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_signin_invalid_password(self):
        """Sign in unsuccessful, invalid password"""
        response = self.client.post(reverse('signin'), {'username': 'testUser', 'password': 'LosaLozinka'})
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'Podaci koje ste uneli nisu validni!')

    def test_signin_invalid_username(self):
        """Sign in unsuccessful, invalid username"""
        response=self.client.post(reverse('signin'), {'username': 'novoIme', 'password': 'passwordTest'})
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'Podaci koje ste uneli nisu validni!')

    def test_signin_already_signed_in(self):
        """User is already signed in, redirect to index page"""
        self.client.login(username='testUser', password='passwordTest')
        response = self.client.get(reverse('signin'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_signin_get_request(self):
        response = self.client.get(reverse('signin'))
        self.assertEqual(response.status_code, 200)

    def tearDown(self):
        self.client.logout()

class TestRegister(TestCase):
    def setUp(self):
        self.client=Client()

    def test_register_success(self):
        """Registration successful, valid credentials, redirect to index"""
        response = self.client.post(reverse('register'),
        {'username': 'testUser', 'email':'test@email.com', 'nickname':'tester', 'private_information':'private_info',
         'password1': 'passwordTest','password2':'passwordTest'})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))
        self.assertTrue(User.objects.filter(username='testUser').exists())

    def test_register_passwords_different(self):
        """Passwords dont match"""
        response=self.client.post(reverse('register'),
        {'username': 'testUser', 'email': 'test@email.com', 'nickname': 'tester',
        'private_information': 'private_info','password1': 'passwordTest', 'password2': 'passwordTest2'})
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, 'The two password fields didn’t match.')

    def test_register_user_already_exists(self):
        """User is already registered, redirect to register page"""
        self.client.login(username='testUser', password='passwordTest')
        response = self.client.post(reverse('register'),{'username': 'testUser', 'email':'test@email.com', 'nickname':'tester', 'private_information':'private_info',
         'password1': 'passwordTest','password2':'passwordTest'})
        self.assertEqual(response.status_code, 302)
        self.assertTrue(User.objects.filter(username='testUser').exists())

    def test_register_get_request(self):
        """GET request"""
        response = self.client.get(reverse('register'))
        self.assertEqual(response.status_code, 200)
        self.assertFalse(User.objects.filter(username='testUser').exists())

    def tearDown(self):
        self.client.logout()

class TestLogout(TestCase):
    def setUp(self):
        self.client=Client()
        self.user=User.objects.create_user(username='testUser', password='passwordTest')
        self.client.login(username='testUser', password='passwordTest')

    def test_logout_success(self):
        self.client.logout()

class TestAddList(TestCase):
    def setUp(self):
        self.client=Client()
        self.regular_user=User.objects.create_user(username='regular_user', password='passwordTest1', type=User.UserType.REGULAR)
        self.vip_user=User.objects.create_user(username='vip_user', password='passwordTest2', type=User.UserType.VIP)

    def test_add_list_success(self):
        """User is authenticated and vip"""
        self.client.login(username='vip_user', password='passwordTest2')
        response = self.client.post(reverse('add_list'), {'list_name': 'MojaLista'})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists_view', kwargs={'list_name': 'MojaLista'}))
        self.assertTrue(List.objects.filter(name='MojaLista', user=self.vip_user).exists())

    def test_add_list_already_exists(self):
        """List already exists"""
        self.client.login(username='vip_user', password='passwordTest2')
        List.objects.create(name='MojaLista', user=self.vip_user)
        response = self.client.post(reverse('add_list'), {'list_name': 'MojaLista'})

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists_view', kwargs={'list_name': 'MojaLista'}))
        self.assertEqual(List.objects.filter(name='MojaLista', user=self.vip_user).count(), 1)

    def test_add_list_regular_user(self):
        """Regular user"""
        self.client.login(username='regular_user', password='passwordTest1')
        response=self.client.post(reverse('add_list'), {'list_name': 'MojaLista'})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))
        self.assertFalse(List.objects.filter(name='MojaLista', user=self.regular_user).exists())

    def test_add_list_not_authenticated(self):
        """User is not authenticated"""
        response = self.client.post(reverse('add_list'), {'list_name': 'MojaLista'})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))

    def test_add_list_get_request(self):
        """GET request"""
        self.client.login(username='vip_user', password='passwordTest2')
        response = self.client.get(reverse('add_list'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))
        self.assertFalse(List.objects.filter(name='MojaLista', user=self.vip_user).exists())

    def tearDown(self):
        self.client.logout()

class TestRemoveList(TestCase):
    def setUp(self):
        self.client = Client()
        self.regular_user = User.objects.create_user(username='regular_user', password='passwordTest1',                                         type=User.UserType.REGULAR)
        self.vip_user = User.objects.create_user(username='vip_user', password='passwordTest2', type=User.UserType.VIP)
        self.list1 = List.objects.create(name='Lista1', user=self.vip_user)
        self.list2 = List.objects.create(name='Lista2', user=self.vip_user)

    def test_remove_list_success(self):
        """User is authenticated and vip"""
        self.client.login(username='vip_user', password='passwordTest2')
        response = self.client.post(reverse('remove_list'), {'list_id': self.list1.id, 'current_list_id': self.list2.id})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists_view', kwargs={'list_name': self.list2.name}))
        self.assertFalse(List.objects.filter(name='Lista1', user=self.vip_user).exists())

    def test_remove_list_current_list(self):
        """If current list removed, redirect to lists"""
        self.client.login(username='vip_user', password='passwordTest2')
        response = self.client.post(reverse('remove_list'), {'list_id': self.list1.id, 'current_list_id': self.list1.id})
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))
        self.assertFalse(List.objects.filter(name='Lista1', user=self.vip_user).exists())

    def test_remove_list_not_authenticated(self):
        """User is not authenticated"""
        response = self.client.post(reverse('remove_list'), {
            'list_id': self.list1.id,
            'current_list_id': self.list2.id
        })
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))
        self.assertTrue(List.objects.filter(id=self.list1.id).exists())

    def test_remove_list_get_request(self):
        """GET request"""
        self.client.login(username='vip_user', password='passwordTest2')
        response=self.client.get(reverse('remove_list'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('lists'))
        self.assertTrue(List.objects.filter(id=self.list1.id).exists())

    def tearDown(self):
        self.client.logout()

class TestForgottenPassword(TestCase):
    def setUp(self):
        self.client = Client()
        self.user = User.objects.create_user(
            username='testUser',
            password='OldPassword123',
            private_information='secret123'
        )

    def setUp(self):
        self.client = Client()
        self.user = User.objects.create_user(
            username='testUser',
            password='OldPassword123',
            private_information='secret123'
        )

    def test_fp_get_request(self):
        """GET request — returns the forgotten password form"""
        response = self.client.get(reverse('forgotten_password'))
        self.assertEqual(response.status_code, 200)
        self.assertTemplateUsed(response, 'forgotten_password.html')
        self.assertContains(response, '<form')
        self.assertContains(response, 'Continue')

    def test_fp_user_does_not_exist(self):
        """Invalid username — shows correct error message"""
        response = self.client.post(reverse('forgotten_password'), {
            'username': 'noUser',
            'private_information': 'anything'
        })
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "A user with this username doesn't exist", html=True)

    def test_fp_invalid_private_information(self):
        """Wrong private information"""
        response = self.client.post(reverse('forgotten_password'), {
            'username': 'testUser',
            'private_information': 'wrongInfo'
        })
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "This information isn't valid for this user", html=True)
        # Lozinka se ne menja
        self.user.refresh_from_db()
        self.assertTrue(self.user.check_password('OldPassword123'))

    def test_fp_success(self):
        """Correct username and private information"""
        response = self.client.post(reverse('forgotten_password'), {
            'username': 'testUser',
            'private_information': 'secret123'
        })
        self.assertEqual(response.status_code, 200)
        self.assertContains(response, "Your new password is")
        old_password_hash = self.user.password
        self.user.refresh_from_db()
        self.assertNotEqual(self.user.password, old_password_hash)

    def tearDown(self):
        self.client.logout()

class TestAdminRequest(TestCase):
    def setUp(self):
        self.client = Client()
        self.regular_user = User.objects.create_user(
            username='regular', password='pass123', type=User.UserType.REGULAR
        )
        self.admin_user = User.objects.create_user(
            username='admin', password='adminpass', type=User.UserType.ADMIN, is_staff=True
        )
        self.vip_candidate = User.objects.create_user(
            username='candidate', password='candypass', type=User.UserType.REGULAR
        )
        self.vip_request = VipRequest.objects.create(user=self.vip_candidate)

    def test_not_authenticated_redirects_to_index(self):
        """User is not authenticated"""
        response = self.client.get(reverse('admin_request'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_regular_user_redirects_to_index(self):
        """Regulat user"""
        self.client.login(username='regular', password='pass123')
        response = self.client.get(reverse('admin_request'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_admin_can_approve_vip_request(self):
        """Admin approves request"""
        self.client.login(username='admin', password='adminpass')
        response = self.client.post(reverse('admin_request'), {
            'action': 'approve',
            'id': self.vip_request.id
        })
        self.vip_candidate.refresh_from_db()
        self.assertEqual(response.status_code, 200)
        self.assertEqual(self.vip_candidate.type, User.UserType.VIP)
        self.assertFalse(VipRequest.objects.filter(user=self.vip_candidate).exists())

    def test_admin_can_deny_vip_request(self):
        """Admin does not approve request"""
        self.client.login(username='admin', password='adminpass')
        response = self.client.post(reverse('admin_request'), {
            'action': 'deny',
            'id': self.vip_request.id
        })
        self.vip_candidate.refresh_from_db()
        self.assertEqual(response.status_code, 200)
        self.assertEqual(self.vip_candidate.type, User.UserType.REGULAR)
        self.assertFalse(VipRequest.objects.filter(user=self.vip_candidate).exists())

    def test_no_vip_requests_message_displayed(self):
        """There are no VIP requests"""
        self.client.login(username='admin', password='adminpass')
        VipRequest.objects.all().delete()
        response = self.client.get(reverse('admin_request'))
        self.assertContains(response, "There are no VIP requests")

    def tearDown(self):
        self.client.logout()

class TestAdminReport(TestCase):
    def setUp(self):
        self.client = Client()

        self.regular_user = User.objects.create_user(
            username='regular', password='pass123', type=User.UserType.REGULAR
        )

        self.admin_user = User.objects.create_user(
            username='admin', password='adminpass', type=User.UserType.ADMIN, is_staff=True
        )
        self.book = Book.objects.create(title="Sample Book")

        self.review_author = User.objects.create_user(
            username='author', password='authorpass'
        )
        self.review = Review.objects.create(user=self.review_author, comment="Test review",
                                            book=self.book, rating=5)
        self.report = ReviewReport.objects.create(review=self.review, description="Inappropriate")

    def test_not_authenticated_redirects_to_index(self):
        """User is not authenticated"""
        response = self.client.get(reverse('admin_report'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_regular_user_redirects_to_index(self):
        """Regular user"""
        self.client.login(username='regular', password='pass123')
        response = self.client.get(reverse('admin_report'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, reverse('index'))

    def test_admin_can_delete_reported_review(self):
        """Admin deletes review"""
        self.client.login(username='admin', password='adminpass')
        response = self.client.post(reverse('admin_report'), {
            'action': 'delete',
            'id': self.report.id
        })
        self.assertEqual(response.status_code, 200)
        self.assertFalse(Review.objects.filter(id=self.review.id).exists())
        self.assertFalse(ReviewReport.objects.filter(id=self.report.id).exists())

    def test_admin_can_ignore_report(self):
        """Admin does not delete review"""
        self.client.login(username='admin', password='adminpass')
        response = self.client.post(reverse('admin_report'), {
            'action': 'ignore',
            'id': self.report.id
        })
        self.assertEqual(response.status_code, 200)
        self.assertTrue(Review.objects.filter(id=self.review.id).exists())
        self.assertFalse(ReviewReport.objects.filter(id=self.report.id).exists())

    def test_no_reports_message_displayed(self):
        """There is no reports"""
        self.client.login(username='admin', password='adminpass')
        ReviewReport.objects.all().delete()
        response = self.client.get(reverse('admin_report'))
        self.assertContains(response, "There are no review reports at this time")

    def tearDown(self):
        self.client.logout()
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
        self.existing_user = User.objects.create_user(username='exists', password='exists123', email='exists@test.com',
                                                      nickname='Exists')
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('update_user'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_valid_data(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        new_username, new_email, new_nickname = 'newtest', 'new@test.com', 'NewTest'

        response = self.client.post(reverse('update_user'), data={
            'username': new_username,
            'email': new_email,
            'nickname': new_nickname,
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
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('change_password'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_valid_data(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        current_pass = 'thisismypass'
        new_pass = 'thisismynewpass'

        response = self.client.post(reverse('change_password'), data={
            'current': current_pass,
            'new1': new_pass,
            'new2': new_pass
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
        self.user = User.objects.create_user(username='test', password='thisismypass', email='test@test.com',
                                             nickname='Test')

    def test_get_method(self):
        response = self.client.get(reverse('vip_request'))

        self.assertRedirects(response, reverse('profile'), fetch_redirect_response=False)

    def test_request_sent(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('vip_request'), data={
            'message': ""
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
            'rating': 3,
            'comment': "I like it."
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
        review = Review.objects.create(user=self.user, book=book, comment=original_comment, rating=original_rating)

        new_comment, new_rating = "I like it more!", 4

        response = self.client.post(reverse('add_review', args=[book.site_id]), data={
            'rating': new_rating,
            'comment': new_comment,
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
        another_edition_book = Book.objects.create(title='Pride and Prejudice', author='Jane Austen',
                                                   site_id=another_edition_site_id)
        review = Review.objects.create(user=self.user, book=another_edition_book, comment=original_comment,
                                       rating=original_rating)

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

        self.assertRedirects(response, reverse('book_details', args=[self.review.book.site_id]),
                             fetch_redirect_response=False)

    def test_description_not_given(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        response = self.client.post(reverse('report_review', args=[self.review.id]), data={})

        self.assertEqual(response.status_code, 400)

    def test_report_sent(self):
        self.assertTrue(self.client.login(username='test', password='thisismypass'))

        report_description = "Rude comment!"
        response = self.client.post(reverse('report_review', args=[self.review.id]), data={
            'description': report_description
        })

        self.assertRedirects(response, reverse('book_details', args=[self.review.book.site_id]),
                             fetch_redirect_response=False)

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


class IndexViewTest(TestCase):
    def test_method_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))

    def test_get_method_unregistered(self):
        response = self.client.get(reverse('index'))
        self.assertEqual(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        titles = soup.find_all(class_="genre-title")
        self.assertEqual(len(titles), 5)

        books = soup.find_all(class_="book")
        self.assertEqual(len(books), 50)

    def test_get_method_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        titles = soup.find_all(class_="genre-title")
        self.assertEqual(len(titles), 5)

        books = soup.find_all(class_="book")
        self.assertEqual(len(books), 50)

        self.client.get(reverse('logout'))

        user.type = 2
        user.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

        titles = soup.find_all(class_="genre-title")
        self.assertEqual(len(titles), 5)

        books = soup.find_all(class_="book")
        self.assertEqual(len(books), 50)

        self.client.get(reverse('logout'))

    def test_search_method_unregistered(self):
        response = self.client.post(reverse('index'), data={'q': 'Macbeth'})
        self.assertEqual(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        books = soup.find_all(class_="book")
        self.assertGreater(len(books), 0)

    def test_search_method_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        books = soup.find_all(class_="book")
        self.assertGreater(len(books), 0)

        self.client.get(reverse('logout'))

        user.type = 2
        user.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.get(reverse('index'))

        self.assertEqual(response.status_code, 200)

        books = soup.find_all(class_="book")
        self.assertGreater(len(books), 0)

        self.client.get(reverse('logout'))


class ListViewTest(TestCase):
    def test_view_list_unregistered(self):
        response = self.client.get(reverse('lists'))
        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/signin/')

    def test_view_list_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.default_list = 1
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.default_list = 1
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.default_list = 1
        want_list.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        time.sleep(5)

        response = self.client.get(reverse('lists'), follow=True)
        # print(response.redirect_chain)
        time.sleep(5)
        self.assertEqual(response.status_code, 200)

        self.assertContains(response, "Read")
        self.assertContains(response, "Reading")
        self.assertContains(response, "Want to read")

        self.client.logout()

        user.type = 2
        user.save()
        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        time.sleep(5)

        response = self.client.get(reverse('lists'), follow=True)
        # print(response.redirect_chain)
        time.sleep(5)
        self.assertEqual(response.status_code, 200)

        self.assertContains(response, "Read")
        self.assertContains(response, "Reading")
        self.assertContains(response, "Want to read")

        self.client.logout()

    def test_view_list_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('lists'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))


class BookDetailsTest(TestCase):
    def test_view_book_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('book_details', args=['EvqJCGeqKhsC']))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))

    def test_view_book_unregistered(self):
        response = self.client.get(reverse('book_details', args=['EvqJCGeqKhsC']))
        self.assertEquals(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        image = soup.find_all(class_="book-image")
        self.assertEquals(len(image), 1)

        title = soup.find_all(class_="book-title")
        self.assertEquals(len(title), 1)

        description = soup.find_all(class_="description")
        self.assertEquals(len(description), 1)

    def test_view_book_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()
        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.get(reverse('book_details', args=['EvqJCGeqKhsC']))
        self.assertEquals(response.status_code, 200)

        soup = BeautifulSoup(response.content, "html.parser")
        image = soup.find_all(class_="book-image")
        self.assertEquals(len(image), 1)

        title = soup.find_all(class_="book-title")
        self.assertEquals(len(title), 1)

        description = soup.find_all(class_="description")
        self.assertEquals(len(description), 1)

        review = soup.find_all(class_="write-review")
        self.assertEquals(len(review), 1)

        self.client.logout()


class RemoveBookFromListTest(TestCase):

    def test_remove_book_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('remove_book_from_list'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))

    def test_remove_book_unregistered(self):
        response = self.client.get(reverse('remove_book_from_list'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/')

        self.client.get(reverse('logout'))

    def test_remove_book_registeres(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.default_list = 1
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.default_list = 1
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.default_list = 1
        want_list.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.post(reverse('add_book_to_list'),
            {
                'list_id': read_list.id,
                'book_id': 'EvqJCGeqKhsC'
            }, follow=True
        )
        self.assertEquals(response.status_code, 200)

        book = Book.objects.get(site_id='EvqJCGeqKhsC')
        self.assertContains(response, book.title)

        response = self.client.post(reverse('remove_book_from_list'),
            {
                'list_id': read_list.id,
                'book_id': book.id
            }, follow=True
            )
        self.assertEquals(response.status_code, 200)

        self.assertNotContains(response, book.title)

        self.client.logout()


class MoveBookFromListTest(TestCase):

    def test_move_book_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('move_book'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))

    def test_move_book_unregistered(self):
        response = self.client.get(reverse('remove_book_from_list'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/')

        self.client.get(reverse('logout'))

    def test_add_book_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.default_list = 1
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.default_list = 1
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.default_list = 1
        want_list.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.post(reverse('add_book_to_list'),
            {
                'list_id': read_list.id,
                'book_id': 'EvqJCGeqKhsC'
            }, follow=True
        )
        self.assertEquals(response.status_code, 200)

        book = Book.objects.get(site_id='EvqJCGeqKhsC')
        self.assertContains(response, book.title)

        self.client.logout()


class AddBookToList(TestCase):

    def test_add_book_admin(self):
        user = User.objects.create(username="noviAdmin", type=3)
        user.set_password("lozinkica")
        user.save()

        self.assertTrue(self.client.login(username='noviAdmin', password='lozinkica'))

        response = self.client.get(reverse('add_book_to_list'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/request/')

        self.client.get(reverse('logout'))

    def test_add_book_unregistered(self):
        response = self.client.get(reverse('add_book_to_list'))

        self.assertEqual(response.status_code, 302)
        self.assertEqual(response.url, '/')

        self.client.get(reverse('logout'))

    def test_move_book_registered(self):
        user = User.objects.create(username="noviKorisnik", type=1)
        user.set_password("lozinkica")
        user.save()

        read_list = List.objects.create(user=user)
        read_list.name = "Read"
        read_list.default_list = 1
        read_list.save()
        reading_list = List.objects.create(user=user)
        reading_list.name = "Reading"
        reading_list.default_list = 1
        reading_list.save()
        want_list = List.objects.create(user=user)
        want_list.name = "Want to read"
        want_list.default_list = 1
        want_list.save()

        self.assertTrue(self.client.login(username='noviKorisnik', password='lozinkica'))

        response = self.client.post(reverse('add_book_to_list'),
            {
                'list_id': reading_list.id,
                'book_id': 'EvqJCGeqKhsC'
            }, follow=True
        )
        self.assertEquals(response.status_code, 200)

        book = Book.objects.get(site_id='EvqJCGeqKhsC')
        self.assertContains(response, book.title)

        response = self.client.post(reverse('add_book_to_list'),
            {
                'list_id': read_list.id,
                'book_id': book.id
            }, follow=True
        )
        self.assertNotContains(response, book.title)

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
        # napravi korisnika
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
        # napravi korisnika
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

        # ovde dodaj potrazi dugme za dodavanje liste
        add_list_button = self.browser.find_element(By.CLASS_NAME, 'add-list')

        list_names = self.browser.find_elements(By.CLASS_NAME, 'list-name')
        self.assertEquals(len(list_names), 3)

        expected_names = ["Read", "Reading", "Want to read"]
        for i, name in enumerate(list_names):
            self.assertEquals(name.text, expected_names[i])


class SeleniumTestSignin(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/signin"
        user=User.objects.create(username='testUser')
        user.set_password('testPass')
        user.save()

    def tearDown(self):
        self.browser.close()

    def test_signin_success(self):
        self.browser.get(self.appUrl)
        username_input=self.browser.find_element(By.NAME, 'username')
        username_input.send_keys("testUser")
        password_input=self.browser.find_element(By.NAME, 'password')
        password_input.send_keys("testPass")
        submit_button=self.browser.find_element(By.ID, 'sign-in-button')
        submit_button.click()
        time.sleep(5)
        self.assertIn(reverse('index'), self.browser.current_url)

    def test_signin_wrong_password(self):
        self.browser.get(self.appUrl)
        username_input=self.browser.find_element(By.NAME, 'username')
        username_input.send_keys("testUser")
        password_input=self.browser.find_element(By.NAME, 'password')
        password_input.send_keys("badPass")
        submit_button=self.browser.find_element(By.ID, 'sign-in-button')
        submit_button.click()
        time.sleep(5)
        error_output=self.browser.find_element(By.CLASS_NAME, 'error')
        self.assertEqual(error_output.text, "Podaci koje ste uneli nisu validni!")

    def test_signin_user_does_not_exist(self):
        self.browser.get(self.appUrl)
        username_input=self.browser.find_element(By.NAME, 'username')
        username_input.send_keys("badUser")
        password_input=self.browser.find_element(By.NAME, 'password')
        password_input.send_keys("badPass")
        submit_button=self.browser.find_element(By.ID, 'sign-in-button')
        submit_button.click()
        time.sleep(5)
        error_output=self.browser.find_element(By.CLASS_NAME, 'error')
        self.assertEqual(error_output.text, "Podaci koje ste uneli nisu validni!")

class SeleniumTestRegister(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/register"
        self.existing_user = User.objects.create(username='existingUser')
        self.existing_user.set_password('existingPass')
        self.existing_user.save()

    def tearDown(self):
        self.browser.close()

    def test_register_success(self):
        self.browser.get(self.appUrl)
        self.browser.find_element(By.NAME, 'username').send_keys("newUser")
        self.browser.find_element(By.NAME, 'password1').send_keys("TestPass123")
        self.browser.find_element(By.NAME, 'password2').send_keys("TestPass123")
        self.browser.find_element(By.NAME, 'private_information').send_keys("privateInfo")
        self.browser.find_element(By.NAME, 'email').send_keys("newuser@example.com")
        self.browser.find_element(By.NAME, 'nickname').send_keys("Newbie")
        self.browser.find_element(By.ID, 'register-button').click()
        time.sleep(5)
        self.assertIn(reverse('index'), self.browser.current_url)

    def test_register_password_mismatch(self):
        self.browser.get(self.appUrl)
        self.browser.find_element(By.NAME, 'username').send_keys("newUser")
        self.browser.find_element(By.NAME, 'password1').send_keys("TestPass123")
        self.browser.find_element(By.NAME, 'password2').send_keys("WrongPass123")
        self.browser.find_element(By.NAME, 'private_information').send_keys("privateInfo")
        self.browser.find_element(By.NAME, 'email').send_keys("newuser@example.com")
        self.browser.find_element(By.NAME, 'nickname').send_keys("Newbie")
        self.browser.find_element(By.ID, 'register-button').click()
        time.sleep(5)
        error_output = self.browser.find_element(By.CLASS_NAME, 'error')
        self.assertIn("The data you entered is not valid!", error_output.text)

    def test_register_existing_username(self):
        self.browser.get(self.appUrl)
        self.browser.find_element(By.NAME, 'username').send_keys("existingUser")
        self.browser.find_element(By.NAME, 'password1').send_keys("AnotherPass123")
        self.browser.find_element(By.NAME, 'password2').send_keys("AnotherPass123")
        self.browser.find_element(By.NAME, 'private_information').send_keys("privateInfo")
        self.browser.find_element(By.NAME, 'email').send_keys("someone@example.com")
        self.browser.find_element(By.NAME, 'nickname').send_keys("Someone")
        self.browser.find_element(By.ID, 'register-button').click()
        time.sleep(5)
        error_output = self.browser.find_element(By.CLASS_NAME, 'error')
        self.assertIn("The data you entered is not valid!", error_output.text)

class SeleniumTestLogout(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/logout"
        user=User.objects.create(username='testUser')
        user.set_password('testPass')
        user.save()

    def loginUser(self):
        self.browser.get(self.live_server_url + "/signin")
        self.browser.find_element(By.NAME, 'username').send_keys("testUser")
        self.browser.find_element(By.NAME, 'password').send_keys("testPass")
        self.browser.find_element(By.ID, 'sign-in-button').click()
        time.sleep(5)

    def test_logout_user(self):
        self.loginUser()
        self.browser.get(self.appUrl)
        time.sleep(5)
        self.assertIn(reverse('signin'), self.browser.current_url)

    def tearDown(self):
        self.browser.close()

class SeleniumTestAddLists(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/add_lists"
        self.user=User.objects.create(username='testUser', type=User.UserType.VIP)
        self.user.set_password('testPass')
        self.user.save()

        self.list=List.objects.create(name='testList', user=self.user)
        self.list.save()

    def tearDown(self):
        self.browser.close()

    def login_user(self):
        self.browser.get(self.live_server_url + "/signin")
        self.browser.find_element(By.NAME, 'username').send_keys('testUser')
        self.browser.find_element(By.NAME, 'password').send_keys('testPass')
        self.browser.find_element(By.ID, 'sign-in-button').click()
        time.sleep(5)

    def test_add_new_list_successful(self):
        self.login_user()

        self.browser.get(self.live_server_url + "/lists/"+ self.list.name)

        add_list_button=self.browser.find_element(By.CLASS_NAME, "add-list")
        add_list_button.click()
        time.sleep(5)
        list_name_input=self.browser.find_element(By.NAME, "list_name")
        list_name_input.send_keys("NovaLista")

        confirm_button = self.browser.find_element(By.XPATH, "//div[@id='addList']//button[text()='Confirm']")
        confirm_button.click()
        time.sleep(5)
        self.assertTrue(List.objects.filter(user_id=self.user.id, name="NovaLista").exists())

    def test_add_new_list_list_exists(self):
        self.login_user()
        self.browser.get(self.live_server_url + "/lists/"+ self.list.name)
        add_list_button=self.browser.find_element(By.CLASS_NAME, "add-list")
        add_list_button.click()
        time.sleep(5)
        list_name_input=self.browser.find_element(By.NAME, "list_name")
        list_name_input.send_keys(self.list.name)
        confirm_button = self.browser.find_element(By.XPATH, "//div[@id='addList']//button[text()='Confirm']")
        confirm_button.click()
        time.sleep(5)
        self.assertEqual(List.objects.filter(user_id=self.user.id, name=self.list.name).count(),1)

class SeleniumTestRemoveLists(StaticLiveServerTestCase):
    def setUp(self):
        self.browser = webdriver.Firefox()
        self.appUrl = self.live_server_url + "/remove_list"
        self.user=User.objects.create(username='testUser', type=User.UserType.VIP)
        self.user.set_password('testPass')
        self.user.save()

        self.list=List.objects.create(name='testList', user=self.user)
        self.list.save()

    def tearDown(self):
        self.browser.close()

    def login_user(self):
        self.browser.get(self.live_server_url + "/signin")
        self.browser.find_element(By.NAME, 'username').send_keys('testUser')
        self.browser.find_element(By.NAME, 'password').send_keys('testPass')
        self.browser.find_element(By.ID, 'sign-in-button').click()
        time.sleep(5)

    def test_remove_list_via_modal(self):
        self.login_user()
        self.browser.get(self.live_server_url + "/lists/"+ self.list.name)
        remove_button=self.browser.find_element(By.CLASS_NAME, "remove-list")
        remove_button.click()

        time.sleep(5)
        confirm_button = self.browser.find_element(By.XPATH, "//div[@id='removeList']//button[text()='Yes']")
        confirm_button.click()
        time.sleep(5)
        self.assertFalse(List.objects.filter(name=self.list.name, user=self.user).exists())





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

class SeleniumChangeProfile(StaticLiveServerTestCase):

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

        new_nickname = 'MyNewestNick'
        new_username = 'newtest'
        new_email = 'testnew@test.com'

        edit_button = self.browser.find_element(By.CLASS_NAME, 'edit-profile-button')
        edit_button.click()

        time.sleep(1)

        modal = self.browser.find_element(By.ID, 'edit-user-modal')
        modal.find_element(By.ID, 'nickname').send_keys(new_nickname)
        modal.find_element(By.ID, 'username').send_keys(new_username)
        modal.find_element(By.ID, 'email').send_keys(new_email)

        modal.find_element(By.ID, 'edit-button').click()

        time.sleep(3)

        nickname = self.browser.find_element(By.ID, 'user-nickname')
        username = self.browser.find_element(By.ID, 'user-username')
        email = self.browser.find_element(By.ID, 'user-email')

        self.assertEqual(nickname.text, new_nickname)
        self.assertEqual(username.text, new_username)
        self.assertEqual(email.text, new_email)

    def tearDown(self):
        self.browser.close()
