import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/register_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  final RegisterUsecase _registerUsecase;
  final GoogleSignInUsecase _googleSignInUsecase;

  AuthCubit(this._registerUsecase, this._googleSignInUsecase)
      : super(
          AuthCubitState(),
        );

        
        Future<void> googleSignIn() async {
  emit(state.copyWith(status: AuthStatus.loading));

  final result = await _googleSignInUsecase.call();

  result.fold(
    (redirectUrl) async {
      try {
        debugPrint("Starting authentication with URL: $redirectUrl");
        
        final authResult = await FlutterWebAuth2.authenticate(
          url: redirectUrl,
          callbackUrlScheme: 'beatask', // Changed to match manifest
         // preferEphemeral: true,
        );

        debugPrint("Auth result: $authResult");
        final uri = Uri.parse(authResult);
        final token = uri.queryParameters['token'];
        
        if (token != null) {
          navigationService.to(name: Routes.HOME);
        } else {
          emit(state.copyWith(
            status: AuthStatus.failure,
            errorMessage: 'Authentication succeeded but no token received',
          ));
        }
      } catch (e) {
        emit(state.copyWith(
          status: AuthStatus.failure,
          errorMessage: 'Google sign-in failed: ${e.toString()}',
        ));
      }
    },
    (failure) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: failure.message,
      ));
    },
  );
}
  // Future<void> googleSignIn() async {
  //   emit(state.copyWith(status: AuthStatus.loading));

  //   final result = await _googleSignInUsecase.call();

  //   result.fold(
  //     (redirectUrl) async {
  //       try {
  //         print("Redirect URL: $redirectUrl");

  //         final authResult = await FlutterWebAuth2.authenticate(
  //           url: redirectUrl,
  //           callbackUrlScheme: 'com.example.beatask',
  //         );
  //           print("Full deep link: $authResult"); // Debug the entire URL
  //         print("Raw deep link result: $authResult"); // Debug 4
  //         final uri = Uri.parse(authResult);
  //         print("Parsed URI: $uri"); // Debug 5
  //         print("Token from URI: ${uri.queryParameters['token']}"); // Debug 6
  //         final token = uri.queryParameters['token']; // Extract token
  //         // if (uri.queryParameters.containsKey('token')) {
  //         //   navigationService.to(name: Routes.HOME);
  //         // }
  //         if (token != null) {
  //           // Save token and navigate
  //           navigationService.to(name: Routes.HOME);
  //         } else {
  //           print("Token not found");
  //         }
  //       } catch (e) {
  //         print("Token not found in catch");
  //         emit(state.copyWith(
  //           status: AuthStatus.failure,
  //           errorMessage: 'Google sign-in failed',
  //         ));
  //       }
  //     },
  //     (failure) {
  //       emit(state.copyWith(
  //         status: AuthStatus.failure,
  //         errorMessage: failure.message,
  //       ));
  //     },
  //   );
  // }
  Future<void> register({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final model = ResgisterRequestModel(email: email, password: password);
      FocusManager.instance.primaryFocus?.unfocus();

      final result = await _registerUsecase.call(model);

      result.fold(
        (response) {
          emit(state.copyWith(status: AuthStatus.success));
          toast(response.message);
          if (response.statusCode == null) {
            navigationService.to(name: Routes.ACCOUNTTYPE);
          }
        },
        (error) {
          emit(state.copyWith(
            status: AuthStatus.failure,
            errorMessage: error.message,
          ));
          toast(error.message);
        },
      );
    } catch (e) {
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: 'Unexpected error occurred',
      ));
    }
  }

}
