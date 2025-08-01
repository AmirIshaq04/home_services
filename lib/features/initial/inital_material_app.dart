import 'package:auto_size_text/auto_size_text.dart';
import 'package:beatask_flutter/core/common/constants/constans.dart';
import 'package:beatask_flutter/core/common/theme/theme.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/forgot_password.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/password_updated.dart';
import 'package:beatask_flutter/features/auth/presentation/pages/forgot_password/reset_password_screen.dart';
import 'package:beatask_flutter/features/customer/presentation/pages/nav_bar_screens/customer_navbar.dart';
import 'package:beatask_flutter/features/initial/inital_page.dart';
import 'package:beatask_flutter/features/initial/providers.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/bids/subscription_screen.dart';
import 'package:beatask_flutter/features/professional/presentation/pages/professional_navbar_screens/professional_navbar.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/pages/provider/provider_stripe_verification.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:responsive_framework/responsive_framework.dart';

class InitialMaterialApp extends StatelessWidget {
  const InitialMaterialApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: getAllProviders(),
      child: MaterialApp(
        title: Constants.appName,
        debugShowCheckedModeBanner: false,
        navigatorKey: navigationService.navigationKey,
        // initialRoute: RouteServices.STARTING_POINT,
        routes: RouteServices.routes,
        onGenerateRoute: RouteServices.onGenerateRoute,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        themeMode: ThemeHelper.getTheme(),
        theme: ThemeHelper.lightThemeData,
        darkTheme: ThemeHelper.darkThemeData,
        home: 
       // SubscriptionScreen(),
        SplashScreen(),
       // ProfessionalNavbar(),
       // PasswordUpdated(),
        //ResetPasswordScreen(),
         //ForgotPassword(),
        //ProviderStripeVerification(),
        //SplashScreen(),
        //SubscriptionScreen(),
        //SendRequestScreen(),

        builder: (context, widget) {
          final mediaQuery = MediaQuery.of(context);
          const maxTextScaleFactor = 0.98;
          final constrainedTextScaleFactor =
              mediaQuery.textScaleFactor > maxTextScaleFactor
                  ? maxTextScaleFactor
                  : mediaQuery.textScaleFactor;
          return ProgressHUD(
            child: MediaQuery(
              data: mediaQuery.copyWith(
                  textScaler: TextScaler.linear(constrainedTextScaleFactor)),
              child: ResponsiveBreakpoints.builder(
                breakpoints: [
                  const Breakpoint(start: 0, end: 450, name: MOBILE),
                  const Breakpoint(start: 451, end: 800, name: TABLET),
                  const Breakpoint(start: 801, end: 1920, name: DESKTOP),
                  const Breakpoint(
                      start: 1921, end: double.infinity, name: '4K'),
                ],
                child: widget is Text
                    ? AutoSizeText(
                        widget.data ?? '',
                        style: widget.style,
                        maxLines: widget.maxLines,
                        minFontSize: 8,
                        maxFontSize: 40,
                        overflow: widget.overflow ?? TextOverflow.ellipsis,
                      )
                    : widget!,
              ),
            ),
          );
        },
      ),
    );
  }
}
