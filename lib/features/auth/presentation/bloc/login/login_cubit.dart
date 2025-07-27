import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/login_usecase.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase _loginUsecase;
  LoginCubit(this._loginUsecase) : super(LoginStateSuccess());

  void onRemberMe(bool value) {
    if (state is LoginStateSuccess) {
      final successState = state as LoginStateSuccess;
      emit(successState.copyWith(isRemembered: value));
    }
  }

  void onEmailChanged(String value) {
    if (state is LoginStateSuccess) {
      final successState = state as LoginStateSuccess;
      emit(successState.copyWith(email: value));
    }
  }

  void onPasswordChanged(String value) {
    if (state is LoginStateSuccess) {
      final successState = state as LoginStateSuccess;
      emit(successState.copyWith(password: value));
    }
  }

  Future<void> login(String email, String password) async {
    final currentState = state as LoginStateSuccess;
    try {
      emit(LoginStateLoading());
      final result = await _loginUsecase.call(email, password);
      result.fold(
        (response) {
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
                StorageKeys.user,
                jsonEncode(userModel.toJson()),
              );

              if (currentState.rememberMe) {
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
            emit(LoginStateFailure(
                error: response.message ?? "Something went wrong"));
          }
        },
        (err) {
          emit(LoginStateFailure(error: err.message));
        },
      );
    } catch (e) {
      emit(LoginStateFailure(error: e.toString()));
    }
  }
}
