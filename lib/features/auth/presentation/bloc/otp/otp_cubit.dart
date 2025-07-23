import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class OtpCubit extends Cubit<OtpCubitState> {
  final VerifyOtpUsecases _verifyOtpUsecases;
  OtpCubit(this._verifyOtpUsecases) : super(const OtpCubitState());

  void onOtpChanged(String otp) {
    final isValid = otp.length == 6;
    emit(state.copyWith(isOtpValid: isValid));
  }

  verifyOTP({
    required bool isProvider,
    required String email,
    required String otp,
  }) async {
    if (!state.isOtpValid) return;

    emit(state.copyWith(isLoading: true));
    final progress = ProgressHUD.of(navigationService.context);
    progress?.show();

    try {
      final OtpRequestModel model = OtpRequestModel(email: email, otp: otp);
      final result = await _verifyOtpUsecases.call(model);

      result.fold(
        (response) {
          progress?.dismiss();
          emit(state.copyWith(isLoading: false));

          if (response.statusCode == 200) {
            toast("Otp has been verified");
            if (response.data != null && response.data['user'] != null) {
              final userMap = response.data['user'];
              final user = User.fromJson(userMap);
              StorageService.saveValue(
                  StorageKeys.user, jsonEncode(user.toJson()));
              debugPrint('Saved user data: ${response.data}');
              debugPrint('Saved user data: ${response.data}');
            }
          kLog(jsonEncode(response.data)); 
            navigationService.to(name: Routes.OTPSUCCESS);
            // Future.delayed(Duration.zero, () {
            //   print("in futur${response.data}");
            //   _navigateAfterVerification(
            //     isProfessional: isProfessional,
            //     userData: response.data,
            //   );
            // });
          } else {
            emit(state.copyWith(errorMessage: response.message));
            toast(response.message ?? 'OTP verification failed');
          }
        },
        (error) {
          progress?.dismiss();
          kLog(error.message);
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error.message,
          ));
          toast(error.message);
        },
      );
    } catch (e) {
      progress?.dismiss();
      kLog(e.toString());
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
      toast('An error occurred: ${e.toString()}');
    }
  }

  // void _navigateAfterVerification({
  //   required bool isProvider,
  //   dynamic userData,
  // }) {
  //   debugPrint('Navigating with: isProfessional=$isProvider');
  //   debugPrint('User data: $userData');

  //   final accountType =
  //       userData?['accountType'] ?? (isProvider ? 'provider' : 'customer');
  //   if (accountType == 'provider') {
  //     navigationService.replaceAll(
  //       name: Routes.UPLOADDOCUMENTS,
  //       arguments: {'user': userData},
  //     );
  //   } else {
  //     navigationService.replaceAll(
  //       name: Routes.UPLOADDOCUMENTS,
  //       arguments: {'user': userData},
  //     );
  //   }
  // }
}
