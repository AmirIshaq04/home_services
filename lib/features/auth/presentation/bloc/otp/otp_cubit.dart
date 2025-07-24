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

class OtpCubit extends Cubit<OtpState> {
  final VerifyOtpUsecases _verifyOtpUsecases;
  OtpCubit(this._verifyOtpUsecases) : super(OtpStateSuccess());

  void onOtpChanged(String otp) {
    final isValid = otp.length == 6;

    if (state is OtpStateSuccess) {
      final current = state as OtpStateSuccess;
      emit(current.copyWith(isOtpValid: isValid));
    } else {
      emit(OtpStateSuccess(isOtpValid: isValid));
    }
  }

  verifyOTP({
    required bool isProvider,
    required String email,
    required String otp,
  }) async {
    if (state is! OtpStateSuccess) return;

    final current = state as OtpStateSuccess;
    if (!current.isOtpValid) return;

    try {
      emit(OtpStateLoading());
      final OtpRequestModel model = OtpRequestModel(email: email, otp: otp);
      final result = await _verifyOtpUsecases.call(model);

      result.fold(
        (response) {
          if (response.statusCode == 200) {
            if (response.data != null && response.data['user'] != null) {
              final userMap = response.data['user'];
              final userModel = UserModel.fromJson(response.data);
              StorageService.saveValue(
                StorageKeys.user,
                jsonEncode(userModel.toJson()),
              );
              // final user = User.fromJson(userMap);
              // StorageService.saveValue(
              //     StorageKeys.user, jsonEncode(user.toJson()));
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
            final message = response.data['message'];
            emit(OtpStateFailure(error: message ?? "Something went wrong"));
            toast(response.message ?? 'OTP verification failed');
          }
        },
        (error) {
          emit(OtpStateFailure(error: error.message));
          kLog(error.message);
        },
      );
    } catch (e) {
      kLog(e.toString());
      emit(OtpStateFailure(error: e.toString()));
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
