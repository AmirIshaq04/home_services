import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/account_type/account_type.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/forgot_password.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/password_updated.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/reset_password_screen.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/login/login_screen.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/otp/otp_screen.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/otp/otp_success.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/register/sign_up_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/account_created_success_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/background_check.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/create_profile/create_profile_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/customer_registeration_otp.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/customer_registeration_success.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/calendar_booking_payment_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/instant_booking_payment_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/customer_navbar.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/calendar_booking_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/instant_booking_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/recurring_booking_payment_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/categories_services/see_all_categories.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/categories_services/see_all_services.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/provider_info.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/booking_type/recurring_booking.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/search_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/see_all_reviews_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/send_request_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/send_request_success.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/serach_results_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/services_details_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/message/message_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/app_settings.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/deactivate_account.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/help_support.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/laguages_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/privacy_policy_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/profile_setup.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/profile/saved_providers.dart';
import 'package:beatask_flutter/features/onboarding/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/home/categories_services/home_screen_customer.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_background_check.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_details_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/quote_analytics_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/send_quote.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/send_quote_bid.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/subscription_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_navbar.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/accounts.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/add_accounts.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/new_service.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/profile_information.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/reviews_professional.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/settings/deactivate_professional.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/settings/delete_account_professioanl.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/settings/payment_management.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/settings/service_listing.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/settings/settings_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/show_notifications_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_profile/widhdraw_payment.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_otp_verification.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_registeration_success.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/upload_documents.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/pages/provider/provider_stripe_verification.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/pages/provider/stripe_verification_success.dart';
import 'package:flutter/material.dart';

import '../../features/customer/presentation/pages/nav_bar_screens/home/reviews_screen.dart';

abstract class Routes {
  ///--> define your routes here!
  static const INITIAL = '/initial';
  static const HOME = '/home';
  static const ONBOARDING = '/onboarding';
  static const LOGINSCREEN = '/loginscreen';
  static const REGISTER = '/signup';
  static const OTPVERIFICATION = '/otpverification';
  static const OTPSUCCESS = '/otpsuccess';
  static const ACCOUNTTYPE = '/accountType';
  static const CREATEPROFILESCREEN = '/createProfileScreen';
  static const CUSTOMERREGISTERATIONSUCCESS = '/customerRegisterationSuccess';
  static const CUSTOMERREGISTERATIONOTP = '/customerRegisterationOtp';
  static const BACKGROUNDCHECK = '/backgrounCheck';
  static const PROFESSIONALDETAILSSCREEN = '/professionalProfileRegisteration';
  static const UPLOADDOCUMENTS = '/uploadDocuments';
  static const PROFESSIONALREGISTERATIONSUCCESS =
      '/professionalRegisterationSuccess';
  static const PROFESSIONALBACKGROUNDCHECK = '/professionalBackgroundCheck';
  static const FORGOTPASSWORD = '/forgotPassword';
  static const HOMESCREENCUSTOMER = '/homeScreenCustomer';
  static const SEARCHSCREEN = '/searchScreen';
  static const SEARCHRESULTSSCREEN = '/searchResultsScreen';
  static const INSTANTBOOKINGPAYMENTSCREEN = '/bookingPaymentScreen';
  static const CUSTOMERNAVBAR = '/customerNavBar';
  static const PROFESSIOANLOTPVERIFICATION = '/professionalOtpVerification';
  static const SERVICEDETAILSSCREEN = '/serviceDetailsScreen';
  static const PROVIDERINFO = '/providerInfo';
  static const PROFILESETUP = '/profileSetup';
  static const APPSETTINGS = '/appSettings';
  static const PRIVACYPOLICY = '/privacyPolicy';
  static const HELPANDSUPPORT = '/helpAndSupport';
  static const SAVEDPROVIDERS = '/savedProviders';
  static const REVIEWSSCREEN = '/reviewsScreen';
  static const LANGUAGESSCREEN = '/languagesScreen';
  static const DEACTIVATEACCOUNT = '/deactivateAccount';
  static const CALENDARBOOKINGSCREEN = '/calendarBookingScreen';
  static const MESSAGE = '/message';
  static const SENDREQUESTSCREEN = '/sendRequestScreen';
  static const SENDREQUESTSUCCESS = '/sedRequestSuccess';
  static const SUBSCRIPTIONSCREEN = '/subscriptionScreen';
  static const SENDQOUTEBID = '/sendQuoteBid';
  static const PROFILEINFORMATION = '/profileInformation';
  static const SERVICELISTING = '/serviceListing';
  static const NEWSERVICE = '/newService';
  static const PROFESSIONALREVIEWS = '/professionalReviews';
  static const DEACTIVATEPROFESSIONAL = '/deactivateProfessional';
  static const PAYMENTMANAGEMENT = '/paymentManagement';
  static const ADDACCOUNTS = '/addAccounts';
  static const ACCOUNTS = '/accounts';
  static const WIDHDRAWPAYMENTS = '/widhdrawPayment';
  static const PROFESSIONALNAVBAR = '/professioanalNavbar';
  static const RESETPASSWORDSCREEN = '/resetPasswordScreen';
  static const DELETEACCOUNTPROFESSIONAL = '/deleteAccountProfessional';
  static const INSTANTBOOKINGSCREEN = '/instantBookingScreen';
  static const RECURRINGBOOKING = '/recurringBooking';
  static const SEEALLREVIEWS = '/seeAllReviews';
  static const SHOWNOTIFICATIONS = '/showNotifications';
  static const CALENDARBOOKINGPAYMENTSCREEN = '/calendarBookingPaymentScreen';
  static const RECURRINGBOOKINGPAYMENTSCREEN = '/recurringBookingPaymentScreen';
  static const PROVIDERSTRIPEVERIFICATION = '/providerStripeVerification';
  static const STRIPEVERIFICATIONSUCCESS = '/stripeVerificationSuccess';
  static const PASSWORDUPDATED = '/passwordUpdated';
  static const SEEALLCATEGORIES = '/seeAllCategories';
  static const SEEALLSERVICE = '/seeAllService';
  static const SENDQUOTE = '/sendQuote';
  static const QUOTEANALYTICSSCREEN = '/quoteAnalyticsScreen';
  static const SETTINGSSCREEN = '/settingsScreen';
  static const ACCOUNTCREATEDSUCCESS = '/accountCreatedSuccess';
}

abstract class RouteServices {
  const RouteServices._();
  //static const STARTING_POINT = Routes.CANDIDATE_SETTING;

  ///--> Add your application routes here!
  static Map<String, Widget Function(BuildContext context)> routes = {
    // Routes.INITIAL: (context) => const InitialPage(),
    Routes.ONBOARDING: (context) => OnboardingScreen(),
    Routes.LOGINSCREEN: (context) => LoginScreen(),
    Routes.REGISTER: (context) => SignUpScreen(),
    //Routes.OTPVERIFICATION: (context) => const OtpScreen(),
    Routes.OTPSUCCESS: (context) => const OtpSuccess(),
    // Routes.ACCOUNTTYPE: (context) => const AccountType(),
    Routes.CREATEPROFILESCREEN: (context) => CreateProfileScreen(),
    Routes.CUSTOMERREGISTERATIONSUCCESS: (context) =>
        CustomerRegisterationSuccess(),
    Routes.CUSTOMERREGISTERATIONOTP: (context) => CustomerRegisterationOtp(),
    Routes.BACKGROUNDCHECK: (context) => BackgroundCheck(),
    Routes.PROFESSIONALDETAILSSCREEN: (context) => ProfessionalDetailsScreen(),
    Routes.UPLOADDOCUMENTS: (context) => UploadDocuments(),
    Routes.PROFESSIONALREGISTERATIONSUCCESS: (context) =>
        ProfessionalRegisterationSuccess(),
    Routes.PROFESSIONALBACKGROUNDCHECK: (context) =>
        ProfessionalBackgroundCheck(),
    Routes.FORGOTPASSWORD: (context) => ForgotPassword(),
    Routes.HOMESCREENCUSTOMER: (context) => HomeScreenCustomer(),
    Routes.SEARCHSCREEN: (context) => SearchScreen(),
    Routes.CUSTOMERNAVBAR: (context) => CustomerNavbar(),
    // Routes.INSTANTBOOKINGPAYMENTSCREEN: (context) =>
    //     InstantBookingPaymentScreen(),
    Routes.PROVIDERINFO: (context) => ProviderInfo(),
    Routes.PROFESSIOANLOTPVERIFICATION: (context) =>
        ProfessionalOtpVerification(),
    Routes.SERVICEDETAILSSCREEN: (context) => ServicesDetailsScreen(),
    Routes.PROFILESETUP: (context) => ProfileSetup(),
    Routes.APPSETTINGS: (context) => AppSettings(),
    Routes.PRIVACYPOLICY: (context) => PrivacyPolicyScreen(),
    Routes.HELPANDSUPPORT: (context) => HelpSupport(),
    Routes.SAVEDPROVIDERS: (context) => SavedProviders(),
    Routes.REVIEWSSCREEN: (context) => ReviewsScreen(),
    Routes.LANGUAGESSCREEN: (context) => LaguagesScreen(),
    Routes.DEACTIVATEACCOUNT: (context) => DeactivateAccount(),
    Routes.CALENDARBOOKINGSCREEN: (context) => CalendarBookingScreen(),
    Routes.MESSAGE: (context) => MessageScreen(),
    Routes.SENDREQUESTSCREEN: (context) => SendRequestScreen(),
    Routes.SENDREQUESTSUCCESS: (context) => SendRequestSuccess(),
    Routes.SUBSCRIPTIONSCREEN: (context) => SubscriptionScreen(),
    Routes.SENDQOUTEBID: (context) => SendQuoteBid(),
    Routes.PROFILEINFORMATION: (context) => ProfileInformation(),
    Routes.SERVICELISTING: (context) => ServiceListing(),
    Routes.NEWSERVICE: (context) => NewService(),
    Routes.PROFESSIONALREVIEWS: (context) => ReviewsProfessional(),
    Routes.DEACTIVATEPROFESSIONAL: (context) => DeactivateProfessional(),
    Routes.PAYMENTMANAGEMENT: (context) => PaymentManagement(),
    Routes.ADDACCOUNTS: (context) => AddAccounts(),
    Routes.ACCOUNTS: (context) => Accounts(),
    Routes.WIDHDRAWPAYMENTS: (context) => WidhdrawPayment(),
    Routes.PROFESSIONALNAVBAR: (context) => ProfessionalNavbar(),
    Routes.RESETPASSWORDSCREEN: (context) => ResetPasswordScreen(),
    Routes.DELETEACCOUNTPROFESSIONAL: (context) => DeleteAccountProfessioanl(),
    Routes.INSTANTBOOKINGSCREEN: (context) => InstantBookingScreen(),
    Routes.RECURRINGBOOKING: (context) => RecurringBooking(),
    Routes.SEEALLREVIEWS: (context) => SeeAllReviewsScreen(),
    Routes.SHOWNOTIFICATIONS: (context) => ShowNotificationsScreen(),
    Routes.PROVIDERSTRIPEVERIFICATION: (context) =>
        ProviderStripeVerification(),
    Routes.STRIPEVERIFICATIONSUCCESS: (context) => StripeVerificationSuccess(),
    Routes.PASSWORDUPDATED: (context) => PasswordUpdated(),
    Routes.SEEALLCATEGORIES: (context) => SeeAllCategories(),
    Routes.SEEALLSERVICE: (context) => SeeAllServices(),
    Routes.SENDQUOTE: (context) => SendQuote(),
    Routes.SETTINGSSCREEN: (context) => SettingsScreen(),
    Routes.QUOTEANALYTICSSCREEN: (context) => QuoteAnalyticsScreen(),
    Routes.ACCOUNTCREATEDSUCCESS: (context) => AccountCreatedSuccessScreen(),
  };

  //  add routing animation here!!
  static PageRoute onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      builder: (context) {
        if (settings.name == Routes.SEARCHRESULTSSCREEN) {
          final args = settings.arguments as Map<String, dynamic>;
          return SerachResultsScreen(selectedText: args["selectedText"]);
        }
        if (settings.name == Routes.INSTANTBOOKINGPAYMENTSCREEN) {
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          final selectedDate = args['selectedDate'] as DateTime?;
          final selectedTime = args['selectedTime'].toString();
          final instructions = args['instructions'].toString();
          return InstantBookingPaymentScreen(
            selectedDate: selectedDate,
            selectedTime: selectedTime,
            instructions: instructions,
          );
        }
        if (settings.name == Routes.CALENDARBOOKINGPAYMENTSCREEN) {
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          final selectedDate = args['selectedDate'] as DateTime;
          final selectedTime = args['selectedTime'].toString();
          final instructions = args['instructions'].toString();

          return CalendarBookingPaymentScreen(
            selectedDate: selectedDate,
            selectedTime: selectedTime,
            instructions: instructions,
          );
        }
        if (settings.name == Routes.RECURRINGBOOKINGPAYMENTSCREEN) {
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          final selectedDate = args['selectedDate'] as DateTime;
          final selectedTime = args['selectedTime'].toString();
          final instructions = args['instructions'].toString();
          final summary = args['summary'].toString();

          return RecurringBookingPaymentScreen(
            selectedDate: selectedDate,
            selectedTime: selectedTime,
            instructions: instructions,
            summary:summary,
          );
        }
        if (settings.name == Routes.OTPVERIFICATION) {
          if (settings.name == Routes.OTPVERIFICATION) {
            final args = settings.arguments as Map<String, dynamic>? ?? {};
            return OtpScreen(
              user: User.fromJson(args["user"] ?? {}),
              isProvider: args["isProvider"] ?? false,
            );
          }
        }
        return RouteServices.routes[settings.name] == null
            ? Container()
            : RouteServices.routes[settings.name]!(context);
      },
    );
  }
}
