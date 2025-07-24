import 'package:beatask_flutter/core/env/types/staging.env.dart';
import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/features/auth/data/datasources/auth_datasource.dart';
import 'package:beatask_flutter/features/auth/data/repositories/auth_repositories_impl.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/deactivate_account_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/delete_account_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/login_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/create_profile_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/reset_password_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/signup_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/upload_documents_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/create_profile/create_profile_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/delete_account/delete_account_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/google_login/google_login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/sign_up/sign_up_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/customer/data/datasources/chat_message_data_sorce.dart';
import 'package:beatask_flutter/features/customer/data/datasources/customer_datasource.dart';
import 'package:beatask_flutter/features/customer/data/repositories/customer_repositories_impl.dart';
import 'package:beatask_flutter/features/customer/data/repositories/message_repository_impl.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/messages_repository.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/add_ratings_reviews_service_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/add_review_service_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/calendar_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/create_jobs_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_all_services_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_messages_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_ratings_service_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/get_reviews_service_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/instant_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/recurring_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/send_message.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/show_categories_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/order_status_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/customer/messages/messages_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/create_jobs/create_jobs_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/get_all_services/get_all_services_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/ratings_reviews_service/add_ratings_reviews_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/ratings_reviews_service/get_ratings_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/recurring_booking/recurring_booking_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/add_review_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/service_review/get_reviews_service_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/show_categories/show_categories_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/nav_bar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notification_http_datasource.dart';
import 'package:beatask_flutter/features/notifications/data/datasources/notifications_datasource.dart';
import 'package:beatask_flutter/features/notifications/data/repositories/notifications_repositories_impl.dart';
import 'package:beatask_flutter/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/receive_notifications_usecase.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/send_notifications_usecases.dart';
import 'package:beatask_flutter/features/notifications/domain/usecases/unread_notifications_usecase.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/receive/receive_notifications_cubit.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/send/send_notifications_cubit.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_cubit.dart';
import 'package:beatask_flutter/features/professional/data/datasources/professional_datasource.dart';
import 'package:beatask_flutter/features/professional/data/repositories/professional_repositories_impl.dart';
import 'package:beatask_flutter/features/professional/domain/repositories/professional_repository.dart';
import 'package:beatask_flutter/features/professional/domain/usecases/add_service_usecase.dart';
import 'package:beatask_flutter/features/professional/domain/usecases/get_services_usecase.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/bids/bids_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/get_services/get_services_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/data/datasources/stripe_datasource.dart';
import 'package:beatask_flutter/features/stripe_feature/data/repositories/stripe_feature_repositories_impl.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/repositories/stripe_feature_repository.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_payment_intent_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_stripe_account_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_subscription_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/release_payment_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/stripe_account_link_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/card_validation/card_validation_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/release_payment/release_payment_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;
Future<void> initializeDependencies() async {
  //external
  await BaseHttp.initializeAPIServices();
  sl.registerSingleton(baseHttp);

  //data sources

  sl.registerLazySingleton<NotificationsDatasource>(
    () => NotificationsDatasource(sl(), Staging().socketUrl()),
  );
  sl.registerLazySingleton<NotificationHttpDatasource>(
      () => NotificationHttpDatasource(sl()));
  sl.registerLazySingleton<CustomerDatasource>(() => CustomerDatasource(sl()));
  sl.registerLazySingleton<ProfessionalDatasource>(
      () => ProfessionalDatasource(sl()));
  sl.registerLazySingleton<AuthDatasource>(() => AuthDatasource(sl()));
  sl.registerLazySingleton<MessagesSocketsDataSource>(
      () => MessagesSocketsDataSource(sl()));
  sl.registerLazySingleton<StripeDatasource>(() => StripeDatasource(sl()));
//repo
  sl.registerLazySingleton<NotificationsRepository>(
      () => NotificationsRepositoriesImpl(sl()));
  sl.registerLazySingleton<CustomerRepository>(
      () => CustomerRepositoriesImpl(sl()));
  sl.registerLazySingleton<ProfessionalRepository>(
      () => ProfessionalRepositoriesImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoriesImpl(sl()));
  sl.registerLazySingleton<MessageRepository>(
      () => MessageRepositoryImpl(sl()));
  sl.registerLazySingleton<StripeFeatureRepository>(
      () => StripeFeatureRepositoriesImpl(sl()));

  //use case
  sl.registerLazySingleton(() => SignupUsecase(sl()));
  sl.registerLazySingleton(() => RecurringBookingUsecase(sl()));
  sl.registerLazySingleton(() => CalendarBookingUsecase(sl()));
  sl.registerLazySingleton(() => InstantBookingUsecase(sl()));
  sl.registerLazySingleton(() => CreateJobsUsecase(sl()));
  sl.registerLazySingleton(() => UnreadNotificationsUsecase(sl()));
  sl.registerLazySingleton(() => ReceiveNotificationsUsecase(sl()));
  sl.registerLazySingleton(() => SendNotificationsUsecases(sl()));
  sl.registerLazySingleton(() => ShowCategoriesUsecase(sl()));
  sl.registerLazySingleton(() => GetRatingsServiceUsecase(sl()));
  sl.registerLazySingleton(() => AddRatingsReviewsServiceUsecase(sl()));
  sl.registerLazySingleton(() => GetReviewsServiceUsecase(sl()));
  sl.registerLazySingleton(() => AddReviewServiceUsecase(sl()));
  sl.registerLazySingleton(() => GetAllServicesUsecase(sl()));
  sl.registerLazySingleton(() => GetServicesUsecase(sl()));
  sl.registerLazySingleton(() => DeleteAccountUsecase(sl()));
  sl.registerLazySingleton(() => DeactivateAccountUsecase(sl()));
  sl.registerLazySingleton(() => AddServiceUsecase(sl()));
  sl.registerLazySingleton(() => ReleasePaymentUsecase(sl()));
  sl.registerLazySingleton(() => CreatePaymentIntentUsecase(sl()));
  sl.registerLazySingleton(() => CreateSubscriptionUsecase(sl()));
  sl.registerLazySingleton(() => StripeAccountLinkUsecase(sl()));
  sl.registerLazySingleton(() => CreateProfileUsecase(sl()));
  sl.registerLazySingleton(() => CreateStripeAccountUsecase(
        sl(),
      ));
  sl.registerLazySingleton(() => VerifyOtpUsecases(sl()));
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => UploadDocumentUsecase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUsecase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUsecase(sl()));
  sl.registerLazySingleton(() => GoogleLoginUseCase(sl()));
  sl.registerLazySingleton(() => SendMessageUseCase(sl()));
  sl.registerLazySingleton(() => GetMessagesUsecase(sl()));

  // //bloc
  sl.registerFactory(() => SignUpCubit(sl()));
  sl.registerFactory(() => BidsCubit());
  sl.registerFactory(() => CardValidationCubit());
  sl.registerFactory(() => CalendarBookingCubit(sl()));
  sl.registerFactory(() => InstantBookingCubit(sl()));
  sl.registerFactory(() => CreateJobsCubit(sl()));
  sl.registerFactory(() => AddRatingsReviewsServiceCubit(sl()));
  sl.registerFactory(() => ShowNotificationsCubit(sl(), sl()));
  sl.registerFactory(() => ReceiveNotificationsCubit(sl()));
  sl.registerFactory(() => SendNotificationsCubit(sl()));
  sl.registerFactory(() => ShowCategoriesCubit(sl()));
  sl.registerFactory(() => GetRatingsServiceCubit(sl()));
  sl.registerFactory(() => AddReviewServiceCubit(sl()));
  sl.registerFactory(() => GetReviewsServiceCubit(sl()));
  // sl.registerFactory(() => AddReviewServiceCubit(sl()));
  sl.registerFactory(() => RecurringBookingCubit(sl()));
  sl.registerFactory(() => GetAllServicesCubit(sl()));
  sl.registerFactory(() => GetServicesCubit(sl()));
  sl.registerFactory(() => DeleteAccountCubit(sl()));
  sl.registerFactory(() => DeactivateAccountCubit(sl()));
  sl.registerFactory(() => AddServiceCubit(sl()));
  sl.registerFactory(() => ReleasePaymentCubit(sl()));
  sl.registerFactory(() => CreatePaymentIntentCubit(sl()));
  sl.registerFactory(() => CreateSubscriptionCubit(sl(), sl()));
  sl.registerFactory(() => NavBarCubit());
  sl.registerFactory(() => AccountLinkCubit(sl()));
  sl.registerFactory(() => CreateProfileCubit(
        sl(),
      ));
  sl.registerFactory(() => AccountTypeCubit());
  sl.registerFactory(() => UploadDocumentsCubit(sl()));
  sl.registerFactory(() => OrderStatusCubit());
  sl.registerFactory(() => HomeCubit());
  // sl.registerFactory(() => CalendarCubit());
  sl.registerFactory(() => QuoteNavbarCubit());
  sl.registerFactory(() => ProfessionalNavbarCubit());
  sl.registerFactory(() => SubscriptionCubit());
  sl.registerFactory(() => ProfessionalProfileEditCubit());
  sl.registerFactory(() => PasswordVisibilityCubit());
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => OtpCubit(sl()));
  sl.registerFactory(() => ForgotPasswordCubit(sl()));
  sl.registerFactory(() => ResetPasswordCubit(sl()));
  sl.registerFactory(() => GoogleLoginCubit(sl()));
  sl.registerFactory(() => StripeFeatureCubit(sl()));
  sl.registerFactory(() => MessagesCubit(
        sendMessageUseCase: sl(),
        getMessagesUsecase: sl(),
        messagesSocketsDataSource: sl(),
      ));
}
