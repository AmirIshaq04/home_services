import 'package:beatask_flutter/core/services/http/base_http.dart';
import 'package:beatask_flutter/features/auth/data/datasources/auth_datasource.dart';
import 'package:beatask_flutter/features/auth/data/repositories/auth_repositories_impl.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/login_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/register_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/reset_password_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/upload_documents_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/google_login/google_login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_cubit.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/order_status_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/calendar/calendar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/nav_bar_cubit.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/quote_navbar/quote_navbar_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_cubit.dart';
import 'package:beatask_flutter/features/widgets/password_textfield.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;
Future<void> initializeDependencies() async {
  //external
  await BaseHttp.initializeAPIServices();
  sl.registerSingleton(baseHttp);

  //data sources
  sl.registerLazySingleton<AuthDatasource>(() => AuthDatasource(sl()));
  // sl.registerLazySingleton<CandidateSettingDatasource>(
  //     () => CandidateSettingDatasource(sl()));
  // sl.registerLazySingleton<CompanyFeedDatasource>(
  //     () => CompanyFeedDatasource(sl()));

  // //repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoriesImpl(sl()));
  // sl.registerLazySingleton<CandidateSettingRepository>(
  //     () => CandidateSettingRepositoriesImpl(sl()));
  // sl.registerLazySingleton<CompanyFeedRepository>(
  //     () => CompanyFeedRepositoriesImpl(sl()));

  //use case
  sl.registerLazySingleton(() => RegisterUsecase(
        sl(),
      ));
  sl.registerLazySingleton(() => VerifyOtpUsecases(sl()));
  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => UploadDocumentUsecase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUsecase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUsecase(sl()));
   sl.registerLazySingleton(() => GoogleLoginUseCase(sl()));
  // sl.registerLazySingleton(() => CompanyRegisterUsecase(sl()));
  // sl.registerLazySingleton(() => VerifyOtpUsecases(sl()));
  // sl.registerLazySingleton(() => LoginUsecase(sl()));
  // sl.registerLazySingleton(() => CandidateSettingUseCase(sl()));
  // sl.registerLazySingleton(() => VerifyOtpEmailUpdateUseCase(sl()));
  // sl.registerLazySingleton(() => ChangePasswordUseCase(sl()));
  // sl.registerLazySingleton(() => ChangeUserNameUseCase(sl()));
  // sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
  // sl.registerLazySingleton(() => ResendOtpUseCase(sl()));
  // sl.registerLazySingleton(() => IndustriesUseCase(sl()));
  // sl.registerFactory(() => DesignationUseCase(sl()));
  // sl.registerLazySingleton(() => ComapanyJobsUsecase(sl()));

  // //bloc
  sl.registerFactory(() => NavBarCubit());
  sl.registerFactory(() => AuthCubit(
        sl(),
      ));
  sl.registerFactory(() => AccountTypeCubit());
  sl.registerFactory(() => UploadDocumentsCubit(sl()));
  sl.registerFactory(() => OrderStatusCubit());
  sl.registerFactory(() => HomeCubit());
  sl.registerFactory(() => CalendarCubit());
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
  
  // sl.registerFactory(() => BorderRadiusCubit());
  // sl.registerFactory(() => InboxCubit());
  // sl.registerFactory(() => ProfileCubit());
  // sl.registerFactory(() => CandidateProfileCubit());
  // sl.registerFactory(() => PinFaceAuthCubit());
  // sl.registerFactory(() => ForgotPasswordCubit(sl()));
  // sl.registerFactory(() => AuthCubit(sl()));
  // sl.registerFactory(() => FindTalentBotCubit());

  // //register
  // sl.registerFactory(() => CandidateRegisterCubit(sl()));
  // sl.registerFactory(() => OtpCubit(sl()));
  // sl.registerFactory(() => CompanyRegisterCubit(sl(), sl(), sl()));
  // sl.registerFactory(() => LoginCubit(sl()));

  // //setting... SettingsCubit
  // sl.registerFactory(() => CandidateSettingCubit(sl()));
  // sl.registerFactory(() => OtpVerifyEmailCubit(sl()));
  // sl.registerFactory(() => ChangePasswordCubit(sl()));
  // sl.registerFactory(() => ChangeUserNameCubit(sl()));
  // sl.registerFactory(() => SettingsCubit());

  // //company_side
  // sl.registerFactory(() => AvailableCandidatesCubit());
  // sl.registerFactory(() => FilterCubit());
  // sl.registerFactory(() => JobsCubit(sl()));
  // sl.registerFactory(() => FeedCubit());
}
