// import 'dart:io';

// import 'package:beatask_flutter/core/routes/routes_service.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:beatask_flutter/core/utils/utils.dart';
// import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
// import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
// import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
// import 'package:beatask_flutter/features/auth/domain/usecase/register_usecase.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';
// import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
// import 'package:image_picker/image_picker.dart';

// class AuthCubit extends Cubit<AuthCubitState> {
//   final RegisterUsecase _registerUsecase;
//   final GoogleSignInUsecase _googleSignInUsecase;

//   AuthCubit(this._registerUsecase, this._googleSignInUsecase)
//       : super(
//           AuthCubitState(isFormValid: false),
//         );

//   void validateFormFields({
//     required String email,
//     required String firstName,
//     required String lastName,
//     required String phone,
//     required String password,
//     required String address,
//     required String description,
//     required XFile? profileImage,
//   }) {
//     final isFormValid = email.isNotEmpty &&
//         firstName.isNotEmpty &&
//         lastName.isNotEmpty &&
//         phone.isNotEmpty &&
//         password.isNotEmpty &&
//         address.isNotEmpty &&
//         description.isNotEmpty &&
//         profileImage != null;

//     emit(state.copyWith(isFormValid: isFormValid));
//   }

//   onAgreedToTerms(bool value) {
//     emit(state.copyWith(agreedToTerms: value));
//   }

//   onTwoFactorAuth(bool value) {
//     emit(state.copyWith(twoFactorAuth: value));
//   }

//   //
//   final ImagePicker imagePicker = ImagePicker();
//   Future<void> pickProfile() async {
//     final XFile? selectedImage =
//         await imagePicker.pickImage(source: ImageSource.gallery);
//     emit(state.copyWith(profilePicture: selectedImage, showImageError: false));
//   }

//   void toggleImageError(bool isError) {
//     debugPrint('Setting showImageError to $isError');
//     emit(state.copyWith(showImageError: isError));
//   }

//   Future<void> googleSignIn() async {
//     emit(state.copyWith(status: AuthStatus.loading));

//     final result = await _googleSignInUsecase.call();
//     result.fold(
//       (redirectUrl) async {
//         try {
//           debugPrint("Starting authentication with URL: $redirectUrl");

//           final authResult = await FlutterWebAuth2.authenticate(
//             url: redirectUrl,
//             callbackUrlScheme: 'beatask',
//             // preferEphemeral: true,
//           );

//           debugPrint("Auth result: $authResult");
//           final uri = Uri.parse(authResult);
//           final token = uri.queryParameters['token'];

//           if (token != null) {
//             navigationService.to(name: Routes.HOME);
//           } else {
//             emit(state.copyWith(
//               status: AuthStatus.failure,
//               errorMessage: 'Authentication succeeded but no token received',
//             ));
//           }
//         } catch (e) {
//           emit(state.copyWith(
//             status: AuthStatus.failure,
//             errorMessage: 'Google sign-in failed: ${e.toString()}',
//           ));
//         }
//       },
//       (failure) {
//         emit(state.copyWith(
//           status: AuthStatus.failure,
//           errorMessage: failure.message,
//         ));
//       },
//     );
//   }

//   Future<void> register({
//     required String email,
//     required String password,
//     required String firstName,
//     required String lastName,
//     required String phone,
//     required String description,
//     required XFile? profileImage,
//     required SelectedAccountType accountType,
//     required String homeAddress,
//   }) async {
//     final progress = ProgressHUD.of(navigationService.context);
//     try {
//       final model = ResgisterRequestModel(
//           email: email,
//           password: password,
//           accountType: accountType,
//           agreedToTerms: state.agreedToTerms,
//           description: description,
//           firstName: firstName,
//           lastName: lastName,
//           homeAddress: homeAddress,
//           phone: phone,
//           profileImage: profileImage,
//           twoFactorAuth: state.twoFactorAuth);
//       FocusManager.instance.primaryFocus?.unfocus();
//       progress?.show();
//       final result = await _registerUsecase.call(model);

//       result.fold(
//         (response) {
//           progress?.dismiss();

//           if (response.statusCode.toString() == '201') {
//             toast(response.message.toString());
//             navigationService.to(name: Routes.OTPVERIFICATION, arguments: {
//               'user': User(name: firstName, email: email).toJson(),
//               'isProfessional': false,
//             });
//           }
//         },
//         (error) {
//           progress?.dismiss();
//           emit(state.copyWith(
//             status: AuthStatus.failure,
//             errorMessage: error.message,
//           ));
//           toast(error.message);
//         },
//       );
//     } catch (e) {
//       progress?.dismiss();
//       emit(state.copyWith(
//         status: AuthStatus.failure,
//         errorMessage: 'Unexpected error occurred',
//       ));
//     }
//   }
// }

import 'dart:io';

import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/google_signin_usecase.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/register_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';
import 'package:image_picker/image_picker.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  final RegisterUsecase _registerUsecase;
  final GoogleSignInUsecase _googleSignInUsecase;

  AuthCubit(this._registerUsecase, this._googleSignInUsecase)
      : super(const AuthCubitState());

  void validateFormFields({
    required String email,
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
    required String address,
    required String description,
    required XFile? profileImage,
    required bool agreedToTerms,
    required bool twoFactorAuth,
  }) {
    final isFormValid = email.isNotEmpty &&
        firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        phone.isNotEmpty &&
        password.isNotEmpty &&
        address.isNotEmpty &&
        description.isNotEmpty &&
        profileImage != null &&
        agreedToTerms &&
        twoFactorAuth;

    emit(state.copyWith(
      email: email,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      password: password,
      address: address,
      description: description,
      profilePicture: profileImage,
      agreedToTerms: agreedToTerms,
      twoFactorAuth: twoFactorAuth,
      isFormValid: isFormValid,
    ));
  }

  void onAgreedToTerms(bool value) {
    emit(state.copyWith(agreedToTerms: value));
    _validateCurrentState();
  }

  void onTwoFactorAuth(bool value) {
    emit(state.copyWith(twoFactorAuth: value));
    _validateCurrentState();
  }

  final ImagePicker imagePicker = ImagePicker();
  Future<void> pickProfile() async {
    final XFile? selectedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);
    emit(state.copyWith(
      profilePicture: selectedImage,
      showImageError: false,
    ));
    _validateCurrentState();
  }

  void toggleImageError(bool isError) {
    emit(state.copyWith(showImageError: isError));
  }

  void _validateCurrentState() {
    validateFormFields(
      email: state.email ?? '',
      firstName: state.firstName ?? '',
      lastName: state.lastName ?? '',
      phone: state.phone ?? '',
      password: state.password ?? '',
      address: state.address ?? '',
      description: state.description ?? '',
      profileImage: state.profilePicture,
      agreedToTerms: state.agreedToTerms,
      twoFactorAuth: state.twoFactorAuth,
    );
  }

  Future<void> googleSignIn() async {
    emit(state.copyWith(status: AuthStatus.loading));

    final result = await _googleSignInUsecase.call();
    result.fold(
      (redirectUrl) async {
        try {
          final authResult = await FlutterWebAuth2.authenticate(
            url: redirectUrl,
            callbackUrlScheme: 'beatask',
          );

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

  Future<void> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String description,
    required XFile? profileImage,
    required SelectedAccountType accountType,
    required String homeAddress,
  }) async {
    final progress = ProgressHUD.of(navigationService.context);
    debugPrint(
        '[AUTH_CUBIT] Starting registration - accountType: $accountType');
    try {
      final model = ResgisterRequestModel(
          email: email,
          password: password,
          accountType: accountType,
          agreedToTerms: state.agreedToTerms,
          description: description,
          firstName: firstName,
          lastName: lastName,
          homeAddress: homeAddress,
          phone: phone,
          profileImage: profileImage,
          twoFactorAuth: state.twoFactorAuth);
      debugPrint(
          '[AUTH_CUBIT] Model created: ${await model.toFormData().then((fd) => fd.fields)}');
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();
      final result = await _registerUsecase.call(model);

      result.fold(
        (response) {
          debugPrint(
              '[AUTH_CUBIT] Registration response: ${response.toString()}');
          progress?.dismiss();

          if (response.statusCode.toString() == '201') {
            toast(response.message.toString());

            // navigationService.to(name: Routes.OTPVERIFICATION, arguments: {
            //   'user': User(name: firstName, email: email).toJson(),
            //   'isProfessional': accountType == SelectedAccountType.professional,
            // });
            navigationService.to(name: Routes.OTPVERIFICATION, arguments: {
              'user': User(
                name: firstName,
                email: email,
                accountType: accountType == SelectedAccountType.professional
                    ? 'professional'
                    : 'customer',
              ).toJson(),
              'isProfessional': accountType == SelectedAccountType.professional,
            });
            print("Selected account type in cubit is: $accountType");
          } else {
            toast(response.message.toString());
          }
        },
        (error) {
          debugPrint('[AUTH_CUBIT] Registration error: ${error.toString()}');
          progress?.dismiss();
          emit(state.copyWith(
            status: AuthStatus.failure,
            errorMessage: error.message,
          ));
          toast(error.message);
        },
      );
    } catch (e) {
      progress?.dismiss();
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: 'Unexpected error occurred',
      ));
    }
  }
}
