import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/reset_password_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/reset_password_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordUsecase _resetPasswordUsecase;
  ResetPasswordCubit(this._resetPasswordUsecase)
      : super(const ResetPasswordSuccess(
          password: '',
          confirmPassword: '',
          isFormValid: false,
        ));
  bool _validateForm(String password, String confirmPassword) {
    final passwordRegex =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d@$!%*?&]{8,}$');

    return passwordRegex.hasMatch(password) && password == confirmPassword;
  }

  void updatePassword(String password) {
    final current = state as ResetPasswordSuccess;
    final trimmed = password.trim();
    final newState = current.copyWith(
      password: trimmed,
      isFormValid: _validateForm(password, current.confirmPassword),
    );
    emit(newState);
  }

  void updateConfirmPassword(String confirmPassword) {
    final current = state as ResetPasswordSuccess;
    final trimmed = confirmPassword.trim();
    final newState = current.copyWith(
      confirmPassword: trimmed,
      isFormValid: _validateForm(current.password, confirmPassword),
    );
    emit(newState);
  }

  Future<void> resetYourPassword({
    required String password,
    required String confirmPassword,
  }) async {
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.none)) {
      toast("Please connect to the internet and try again");
      return;
    }
    final trimmedPassword = password.trim();
    final trimmedConfirmPassword = confirmPassword.trim();

    if (trimmedPassword != trimmedConfirmPassword) {
      emit(ResetPasswordFailure(error: "Passwords do not match."));
      return;
    }

    try {
      final token = StorageService.getValue(StorageKeys.token);
      kLog("see the token: $token");
      if (token.isEmpty) {
        emit(ResetPasswordFailure(
            error: "Token missing. Please try again via the reset link."));
        return;
      }
      emit(ResetPasswordLoading());
      final model = ResetPasswordRequestModel(password: trimmedPassword);
      FocusManager.instance.primaryFocus?.unfocus();

      final result = await _resetPasswordUsecase.call(token, model);
      result.fold((response) {
        if (response.statusCode == 200) {
          emit(ResetPasswordSuccess(
            password: password,
            confirmPassword: confirmPassword,
            isFormValid: _validateForm(password, confirmPassword),
            showSuccessMessage: true,
          ));
          navigationService.replaceAll(name: Routes.PASSWORDUPDATED);
        } else {
          emit(ResetPasswordFailure(
              error: response.message ??
                  "Something went wrong,Please try again ."));
        }
      }, (err) {
        kLog("Error in forgot password: ${err.message}");
        emit(ResetPasswordFailure(error: err.message));
      });
    } catch (e) {
      emit(ResetPasswordFailure(error: e.toString()));
      kLog("Error : $e.message}");
    }
  }
}
