import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/reset_password_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/reset_password_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/reset_password/reset_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordUsecase _resetPasswordUsecase;
  ResetPasswordCubit(this._resetPasswordUsecase)
      : super(
          ResetPasswordState(
            password: "",
          ),
        );
  Future<void> resetYourPassword({
    required String password,
    required String confirmPassword,
  }) async {
    if (password != confirmPassword) {
      toast("Passwords do not match.");
      return;
    }
    final progress = ProgressHUD.of(navigationService.context);
    try {
      final token = StorageService.getValue(StorageKeys.token);
      kLog("see the token: $token");
      if (token.isEmpty) {
        toast("Token missing. Please try again via the reset link.");
        return;
      }
      final model = ResetPasswordRequestModel(password: password);
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();
      final result = await _resetPasswordUsecase.call(token, model);
      result.fold((response) {
        progress?.dismiss();
        if (response.statusCode == 200) {
          toast(response.message.toString());
          navigationService.replaceAll(name: Routes.PASSWORDUPDATED);
        } else {
          progress?.dismiss();

          toast(response.message ?? "Something went wrong,Please try again .");
        }
      }, (err) {
        progress?.dismiss();
        kLog("Error in forgot password: ${err.message}");
        toast(err.message.toString());
      });
    } catch (e) {
      progress?.dismiss();
      kLog("Error : $e.message}");
      toast(e.toString());
    }
  }
}
