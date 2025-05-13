// import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
// import 'package:beatask_flutter/core/routes/routes_service.dart';
// import 'package:beatask_flutter/core/services/navigation/navigation.dart';
// import 'package:beatask_flutter/core/services/storage/storage.dart';
// import 'package:beatask_flutter/core/utils/utils.dart';
// import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
// import 'package:beatask_flutter/features/auth/domain/usecase/login_usecase.dart';
// import 'package:beatask_flutter/features/auth/presentation/bloc/login/login_cubit_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_progress_hud/flutter_progress_hud.dart';

// class LoginCubit extends Cubit<LoginCubitState> {
//   final LoginUsecase _loginUsecase;
//   LoginCubit(this._loginUsecase) : super(const LoginCubitState());

//   onRemberMe(bool value) {
//     emit(state.copyWith(isRemembered: value));
//   }

//   login(String email, String password) async {
//     final progress = ProgressHUD.of(navigationService.context);

//     progress?.show();
//     final result = await _loginUsecase.call(
//       email,
//       password,
//     );
//     result.fold(
//       (response) {
//         progress?.dismiss();
//         toast(response.message.toString());
//         if (response.statusCode == 200) {
//           if (state.rememberMe) {
//             StorageService.saveValue(StorageKeys.user, response.data);
//             StorageService.saveValue(StorageKeys.rememberMe, response.data);
//           }

//           StorageService.saveValue(StorageKeys.user, response.data);
//           navigationService.to(name: Routes.HOMESCREENCUSTOMER);
//           // final model = UserModel.fromJson(response.data);
//           // if (model.user!.is2FAEnabled!) {
//           // } else {
//           //   if (model.user!.type == "professional") {
//           //     navigationService.replaceAll(name: Routes.HOME);
//           //   } else {
//           //     navigationService.replaceAll(name: Routes.CUSTOMERDETAILSSCREEN);
//           //   }
//           // }
//         }
//       },
//       (err) {
//         progress?.dismiss();
//         toast(err.message);
//       },
//     );
//   }
// }

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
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
        toast(response.message.toString());
        if (response.statusCode == 200) {
          if (state.rememberMe) {
            StorageService.saveValue(StorageKeys.user, response.data);
            StorageService.saveValue(StorageKeys.rememberMe, response.data);
          }
          StorageService.saveValue(StorageKeys.user, response.data);
          navigationService.to(name: Routes.HOMESCREENCUSTOMER);
        }
      },
      (err) {
        progress?.dismiss();
        toast(err.message);
      },
    );
  }
}
