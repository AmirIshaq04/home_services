import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/forgot_password_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/forgot_password_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/forgot_password/forgot_password_cubit_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordCubitState> {
  final ForgotPasswordUsecase _forgotPasswordUsecase;
  ForgotPasswordCubit(this._forgotPasswordUsecase)
      : super(ForgotPasswordInitial());

  Future<void> sendPasswordLink({
    required String email,
  }) async {
    try {
      emit(ForgotPasswordLoading());
      final model = ForgotPasswordRequestModel(email: email);
      FocusManager.instance.primaryFocus?.unfocus();

      final result = await _forgotPasswordUsecase.call(model);
      result.fold((response) {
        if (response.statusCode == 200) {
          emit(ForgotPasswordSuccess(email: email));
        } else {
          emit(ForgotPasswordFailure(
              error: response.message ?? 'Something went wrong'));
        }
      }, (err) {
        kLog("Error in forgot password: ${err.message}");
        emit(ForgotPasswordFailure(error: err.message));
      });
    } catch (e) {
      kLog("Error : $e.message}");
      emit(ForgotPasswordFailure(error: e.toString()));
    }
  }
}
