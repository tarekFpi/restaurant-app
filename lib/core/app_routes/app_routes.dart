// ignore_for_file: prefer_const_constructors
import 'package:get/get.dart';
import 'package:restaurant_booking/core/features/admin/admin_Info/open_details_screen.dart';
import 'package:restaurant_booking/core/features/admin/admin_Info/reservations_policies_screen.dart';
import 'package:restaurant_booking/core/features/admin/admin_Info/socialmedia_screen.dart';
import 'package:restaurant_booking/core/features/admin/home/admin_home_screen.dart';
import 'package:restaurant_booking/core/features/auth/forgot_password/forgot_password.dart';
import 'package:restaurant_booking/core/features/auth/login_screen.dart';
import 'package:restaurant_booking/core/features/auth/sign_up/sign_up_screen.dart';
import 'package:restaurant_booking/core/features/auth/verification_mail_screen/verification_mail_screen.dart';
import 'package:restaurant_booking/core/features/auth/verification_screen/verification_screen.dart';
import 'package:restaurant_booking/core/features/booking/add_card_screen.dart';
import 'package:restaurant_booking/core/features/booking/booking_screen.dart';
import 'package:restaurant_booking/core/features/booking/payment_screen.dart';
import 'package:restaurant_booking/core/features/booking/reservation_complete_screen.dart';
import 'package:restaurant_booking/core/features/booking/reservation_screen.dart';
import 'package:restaurant_booking/core/features/booking/restaurant_book_details_screen.dart';
import 'package:restaurant_booking/core/features/category/restaurants_details_screen.dart';
import 'package:restaurant_booking/core/features/discover/today_restaurant_screen.dart';
import 'package:restaurant_booking/core/features/favourites/favourites_screen.dart';
import 'package:restaurant_booking/core/features/home/home_screen.dart';
import 'package:restaurant_booking/core/features/language/language_screen.dart';
import 'package:restaurant_booking/core/features/notification/notification_screen.dart';
import 'package:restaurant_booking/core/features/privacyPolicy/about_us_screen.dart';
import 'package:restaurant_booking/core/features/privacyPolicy/privacyPolicy_screen.dart';
import 'package:restaurant_booking/core/features/privacyPolicy/terms_conditions_screen.dart';
import 'package:restaurant_booking/core/features/profile/edit_profile_screen.dart';
import 'package:restaurant_booking/core/features/profile/faqs_screen.dart';
import 'package:restaurant_booking/core/features/profile/my_booking_screen.dart';
import 'package:restaurant_booking/core/features/admin/profile/profile_screen.dart';
import 'package:restaurant_booking/core/features/reserved/navigate_screen.dart';
import 'package:restaurant_booking/core/features/reserved/re_schedule_request_screen.dart';
import 'package:restaurant_booking/core/features/reserved/re_schedule_screen.dart';
import 'package:restaurant_booking/core/features/reserved/reservation_request_screen.dart';
import 'package:restaurant_booking/core/features/reserved/write_review_screen.dart';
import 'package:restaurant_booking/core/features/review/review_screen.dart';
import 'package:restaurant_booking/core/features/splash/onboarding_screen.dart';
import 'package:restaurant_booking/core/features/splash/splash_screen.dart';


///=========================App Routes=========================
class AppRoutes {
  static const String splashScreen = "/SplashScreen";
  static const String homeScreen = "/HomeScreen";
  static const String onboardingScreen = "/OnboardingScreen";
  static const String loginScreen = "/LoginScreen";
  static const String verificationMailScreen = "/VerificationMailScreen";
  static const String verificationScreen = "/VerificationScreen";
  static const String forgotPassword = "/ForgotPassword";
  static const String signUpScreen = "/SignUpScreen";
  static const String favouritesScreen = "/FavouritesScreen";
  static const String bookingScreen = "/BookingScreen";
  static const String reservationScreen = "/ReservationScreen";
  static const String paymentScreen = "/PaymentScreen";
  static const String addCardScreen = "/AddCardScreen";
  static const String reservationCompleteScreen = "/ReservationCompleteScreen";
  static const String restaurantBookDetailsScreen = "/RestaurantBookDetailsScreen";
  static const String navigateScreen = "/NavigateScreen";
  static const String reScheduleScreen = "/ReScheduleScreen";
  static const String reservationRequestScreen = "/ReservationRequestScreen";
  static const String reScheduleRequestScreen = "/ReScheduleRequestScreen";
  static const String notificationScreen = "/NotificationScreen";
  static const String profileScreen = "/ProfileScreen";
  static const String editProfileScreen = "/EditProfileScreen";
  static const String myBookingScreen = "/MyBookingScreen";
  static const String writeReviewScreen = "/WriteReviewScreen";
  static const String languageScreen = "/LanguageScreen";
  static const String faqsScreen = "/FaqsScreen";
  static const String restaurantsDetailsScreen = "/RestaurantsDetailsScreen";
  static const String todayRestaurantScreen = "/TodayRestaurantScreen";
  static const String reviewScreen = "/ReviewScreen";
  static const String privacypolicyScreen = "/PrivacypolicyScreen";
  static const String termsConditionsScreen = "/TermsConditionsScreen";
  static const String aboutUSScreen = "/AboutUSScreen";
  static const String adminHomeScreen = "/AdminHomeScreen";
  static const String socialmediaScreen = "/SocialmediaScreen";
  static const String openDetailsScreen = "/OpenDetailsScreen";
  static const String reservationPoliciesScreen = "/ReservationPoliciesScreen";



  static List<GetPage> routes = [

 ///=========================== Onboarding Screen ==========================

    GetPage(name: splashScreen, page: () => SplashScreen()),

    GetPage(name: onboardingScreen, page: () => OnboardingScreen()),

    ///=========================== auth Screen ==========================
    GetPage(name: loginScreen, page: () => LoginScreen()),

    GetPage(name: verificationMailScreen, page: () => VerificationMailScreen()),

    GetPage(name: verificationScreen, page: () => VerificationScreen()),

    GetPage(name: signUpScreen, page: () => SignUpScreen()),

    GetPage(name: forgotPassword, page: () => ForgotPassword()),

    GetPage(name: homeScreen, page: () => HomeScreen()),

    GetPage(name: favouritesScreen, page: () => FavouritesScreen()),

    GetPage(name: bookingScreen, page: () => BookingScreen()),

    GetPage(name: reservationScreen, page: () => ReservationScreen()),

    GetPage(name: paymentScreen, page: () => PaymentScreen()),

    GetPage(name: addCardScreen, page: () => AddCardScreen()),

    GetPage(name: reservationCompleteScreen, page: () => ReservationCompleteScreen()),

    GetPage(name: restaurantBookDetailsScreen, page: () => RestaurantBookDetailsScreen()),

    GetPage(name: navigateScreen, page: () => NavigateScreen()),

    GetPage(name: reScheduleScreen, page: () => ReScheduleScreen()),

    GetPage(name: reservationRequestScreen, page: () => ReservationRequestScreen()),

    GetPage(name: reScheduleRequestScreen, page: () => ReScheduleRequestScreen()),

    GetPage(name: notificationScreen, page: () => NotificationScreen()),

    GetPage(name: profileScreen, page: () => AdminProfileScreen()),

    GetPage(name: editProfileScreen, page: () => EditProfileScreen()),

    GetPage(name: myBookingScreen, page: () => MyBookingScreen()),

    GetPage(name: writeReviewScreen, page: () => WriteReviewScreen()),
    GetPage(name: languageScreen, page: () => LanguageScreen()),
    GetPage(name: faqsScreen, page: () => FaqsScreen()),
    GetPage(name: restaurantsDetailsScreen, page: () => RestaurantsDetailsScreen()),
    GetPage(name: todayRestaurantScreen, page: () => TodayRestaurantScreen()),

    GetPage(name: reviewScreen, page: () => ReviewScreen()),

    GetPage(name: privacypolicyScreen, page: () => PrivacypolicyScreen()),

    GetPage(name: termsConditionsScreen, page: () => TermsConditionsScreen()),

    GetPage(name: aboutUSScreen, page: () => AboutUSScreen()),

    GetPage(name: adminHomeScreen, page: () => AdminHomeScreen()),

    GetPage(name: socialmediaScreen, page: () => SocialmediaScreen()),

    GetPage(name: openDetailsScreen, page: () => OpenDetailsScreen()),

    GetPage(name: reservationPoliciesScreen, page: () => ReservationPoliciesScreen()),


  ];
}
