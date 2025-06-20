import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/forgot_password_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordCubitState> {
  final ForgotPasswordUsecase _forgotPasswordUsecase;
  ForgotPasswordCubit(this._forgotPasswordUsecase)
      : super(ForgotPasswordCubitState(email: ""));

  Future<void> sendPasswordLink({
    required String email,
  }) async {
    final progress = ProgressHUD.of(navigationService.context);
    try {
      final model = ForgotPasswordRequestModel(email: email);
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();
      final result = await _forgotPasswordUsecase.call(model);
      result.fold((response) {
        progress?.dismiss();
        if (response.statusCode == 200) {
          toast(response.message ?? "Password reset link sent.");
          navigationService.to(name: Routes.ONBOARDING);
        } else {
          progress?.dismiss();

          toast(response.message ?? "Something went wrong.");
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
