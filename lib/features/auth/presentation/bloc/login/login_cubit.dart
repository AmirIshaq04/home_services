import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

import '../../../domain/usecase/login_usecase.dart';

class LoginCubit extends Cubit<LoginCubitState> {
  final LoginUsecase _loginUsecase;
  LoginCubit(this._loginUsecase) : super(const LoginCubitState());

  void onRemberMe(bool value) {
    emit(state.copyWith(isRemembered: value));
  }

  void onEmailChanged(String value) {
    emit(state.copyWith(email: value));
  }

  void onPasswordChanged(String value) {
    emit(state.copyWith(password: value));
  }

  Future<void> login(String email, String password) async {
    final progress = ProgressHUD.of(navigationService.context);
    progress?.show();

    final result = await _loginUsecase.call(email, password);
    result.fold(
      (response) {
        progress?.dismiss();

        if (response.statusCode == 200) {
          toast(response.message.toString());
          final data = response.data;
          if (data != null && data is Map && data['user'] != null) {
            final Map<String, dynamic> castedData =
                Map<String, dynamic>.from(data);
            castedData['accountType'] = castedData['user']['accountType'];
            castedData['isProvider'] = castedData['user']['isProvider'];

            final userModel = UserModel.fromJson(castedData);

            StorageService.saveValue(
                StorageKeys.user, jsonEncode(userModel.toJson()));

            if (state.rememberMe) {
              StorageService.saveValue(StorageKeys.rememberMe, true);
              StorageService.saveValue(StorageKeys.rememberedEmail, email);
              StorageService.saveValue(
                  StorageKeys.rememberedPassword, password);
            } else {
              StorageService.removeValue(StorageKeys.rememberMe);
              StorageService.removeValue(StorageKeys.rememberedEmail);
              StorageService.removeValue(StorageKeys.rememberedPassword);
            }

            final accountType = userModel.accountType;
            if (accountType == 'customer') {
              navigationService.to(name: Routes.CUSTOMERNAVBAR);
            } else {
              navigationService.to(name: Routes.PROFESSIONALNAVBAR);
            }
          } else {
            toast('Login response missing user data.');
          }
        } else {
          toast(response.message.toString());
        }
      },
      (err) {
        progress?.dismiss();
        toast(err.message);
      },
    );
  }
}
