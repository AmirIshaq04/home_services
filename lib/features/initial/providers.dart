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
import 'package:beatask_flutter/features/notifications/presentation/bloc/receive/receive_notifications_cubit.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/send/send_notifications_cubit.dart';
import 'package:beatask_flutter/features/notifications/presentation/bloc/show/show_notifications_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/bids/bids_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/professional_profile_edit_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/get_services/get_services_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/card_validation/card_validation_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/release_payment/release_payment_cubit.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit.dart';
import 'package:beatask_flutter/injection_container.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider> getAllProviders() {
  return [
    BlocProvider<NavBarCubit>(create: (_) => sl()),
    BlocProvider<CreateProfileCubit>(create: (_) => sl()),
    BlocProvider<AccountTypeCubit>(create: (_) => sl()),
    BlocProvider<UploadDocumentsCubit>(create: (_) => sl()),
    BlocProvider<OrderStatusCubit>(create: (_) => sl()),
    BlocProvider<HomeCubit>(create: (_) => sl()),
    // BlocProvider<CalendarCubit>(create: (_) => sl()),
    BlocProvider<QuoteNavbarCubit>(
      create: (_) => sl(),
    ),
    BlocProvider<AddServiceCubit>(create: (_) => sl()),
    BlocProvider<CreatePaymentIntentCubit>(create: (_) => sl()),
    BlocProvider<ProfessionalNavbarCubit>(create: (_) => sl()),
    BlocProvider<SubscriptionCubit>(create: (_) => sl()),
    BlocProvider<ProfessionalProfileEditCubit>(create: (_) => sl()),
    BlocProvider<OtpCubit>(create: (_) => sl()),
    BlocProvider<LoginCubit>(create: (_) => sl()),
    BlocProvider<ForgotPasswordCubit>(create: (_) => sl()),
    BlocProvider<ResetPasswordCubit>(create: (_) => sl()),
    BlocProvider<GoogleLoginCubit>(create: (_) => sl()),
    BlocProvider<MessagesCubit>(create: (_) => sl()),
    BlocProvider<StripeFeatureCubit>(create: (_) => sl()),
    BlocProvider<AccountLinkCubit>(create: (_) => sl()),
    BlocProvider<CreateSubscriptionCubit>(create: (_) => sl()),
    BlocProvider<ReleasePaymentCubit>(create: (_) => sl()),
    BlocProvider<DeactivateAccountCubit>(create: (_) => sl()),
    BlocProvider<DeleteAccountCubit>(create: (_) => sl()),
    BlocProvider<GetServicesCubit>(create: (_) => sl()),
    BlocProvider<GetAllServicesCubit>(create: (_) => sl()),
    BlocProvider<RecurringBookingCubit>(create: (_) => sl()),
    BlocProvider<AddReviewServiceCubit>(create: (_) => sl()),
    BlocProvider<GetReviewsServiceCubit>(create: (_) => sl()),
    BlocProvider<AddRatingsReviewsServiceCubit>(create: (_) => sl()),
    BlocProvider<GetRatingsServiceCubit>(create: (_) => sl()),
    BlocProvider<ShowCategoriesCubit>(create: (_) => sl()),
    BlocProvider<SendNotificationsCubit>(create: (_) => sl()),
    BlocProvider<ReceiveNotificationsCubit>(create: (_) => sl()),
    BlocProvider<ShowNotificationsCubit>(create: (_) => sl()),
    BlocProvider<CreateJobsCubit>(create: (_) => sl()),
    BlocProvider<InstantBookingCubit>(create: (_) => sl()),
    BlocProvider<CalendarBookingCubit>(create: (_) => sl()),
    BlocProvider<CardValidationCubit>(create: (_) => sl()),
    BlocProvider<BidsCubit>(create: (_) => sl()),
    BlocProvider<SignUpCubit>(create: (_) => sl()),
  ];
}
