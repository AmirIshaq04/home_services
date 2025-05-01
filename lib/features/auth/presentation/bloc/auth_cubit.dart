import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/resgister_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/register_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  final RegisterUsecase _registerUsecase;
  AuthCubit(this._registerUsecase)
      : super(
          AuthCubitState(),
        );

  register({
    required String email,
    required String password,
  }) async {
    final progress = ProgressHUD.of(navigationService.context);
    progress?.show();
    final ResgisterRequestModel model =
        ResgisterRequestModel(email: email, password: password);
    FocusManager.instance.primaryFocus?.unfocus();
    final result = await _registerUsecase.call(model);
    result.fold(
      (response) {
        progress?.dismiss();
        toast(response.message);
        if (response.statusCode == null) {
          navigationService.to(name: Routes.ACCOUNTTYPE);
        }
      },
      (error) {
        progress?.dismiss();
        print(error.message);
        kLog(error.message);
        toast(error.message);
      },
    );
  }
}
