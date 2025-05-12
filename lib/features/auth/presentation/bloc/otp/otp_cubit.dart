import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/otp_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/otp/otp_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class OtpCubit extends Cubit<OtpCubitState> {
  final VerifyOtpUsecases _verifyOtpUsecases;
  OtpCubit(this._verifyOtpUsecases) : super(const OtpCubitState());

  // Call this method when OTP input changes
  void onOtpChanged(String otp) {
    final isValid = otp.length == 6; // Assuming 6-digit OTP
    emit(state.copyWith(isOtpValid: isValid));
  }

  verifyOTP({
    required bool isProfessional,
    required String email,
    required String otp,
  }) async {
    if (!state.isOtpValid) return; // Prevent submission if OTP is invalid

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
            if (response.data != null) {
              StorageService.saveValue(StorageKeys.user, response.data);
            }

            Future.delayed(Duration.zero, () {
              if (isProfessional) {
                navigationService.replaceAll(name: Routes.UPLOADDOCUMENTS);
              } else {
                navigationService.replaceAll(name: Routes.CUSTOMERNAVBAR);
              }
            });
          } else {
            emit(state.copyWith(errorMessage: response.message));
            toast(response.message ?? 'OTP verification failed');
          }
        },
        (error) {
          progress?.dismiss();
          emit(state.copyWith(
            isLoading: false,
            errorMessage: error.message,
          ));
          toast(error.message);
        },
      );
    } catch (e) {
      progress?.dismiss();
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
      toast('An error occurred: ${e.toString()}');
    }
  }
}