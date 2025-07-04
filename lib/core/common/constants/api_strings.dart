abstract class ApiKeys {
  static String get customerRegister => "/user/createUserProfile";
  static String get googleLogin => "/auth/google/token-login";
  static String get verifyOtp => "/auth/verify-otp";
  static String get login => "/auth/login";
  static String get uploadDocuments => "/document/upload";
  static String get appleLogin => "/auth/apple";
  static String get forgotPassword => "/auth/forgot-password";
  static String get resetPassword => "/auth/reset-password";
  static String get messages => "/messages";
  static String get createStripeAccount => "/stripe/create-account";
  static String get stripeAccountLink => "/stripe/account-link";
  static String get createSubscription => "/stripe/create-subscription";
  static String get createPaymentIntent => "/stripe/create-payment-intent";
  static String get capturePayment => "/stripe/capture-payment";
  static String get addServices => "/services";
  static String get deactiveAccount => "/auth/deactivate-account";
  static String get deleteAccount => "/auth/delete-account";
  static String get getServices => "/services";
  static String get addYourReview => "/reviews/add";
  static String get getServicesReviews => "/reviews/service";
  static String get addServiceRatings => "/ratings/add";
  static String get getServiceRating => "/ratings/service";
  static String get showAllCategories => "/categories";
  static String get sendNotification => "/notifications/send";
  static String get receiveNotifications => "/notifications/user";
  static String get unreadNotifications => "/notifications/unread-count";
}
