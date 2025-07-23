import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/auth/data/models/request/sign_up_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/sign_up/sign_up_state.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecase/signup_usecase.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignupUsecase _usecase;
  SignUpCubit(this._usecase) : super(SignUpStateInitial());

  signUp({
    required SelectedAccountType accountType,
    required String email,
    required String password,
  }) async {
    emit(SignUpStateLoading());
    try {
      final List<ConnectivityResult> connectivityResult =
          await Connectivity().checkConnectivity();

      if (connectivityResult.contains(ConnectivityResult.none)) {
        emit(SignUpStateFailure(
          error:
              "No internet connection. Please connect to the internet and try again.",
        ));
        return;
      }

      final SignUpRequestModel model = SignUpRequestModel(
          email: email, password: password, accountType: accountType);
      final result = await _usecase.call(model);

      result.fold(
        (response) {
          if (response.statusCode == 201) {
            emit(SignUpStateSuccess(
                email: email, password: password, accountType: accountType));
            navigationService.to(name: Routes.OTPVERIFICATION, arguments: {
              'user': User(
                email: email,
                accountType: accountType == SelectedAccountType.provider
                    ? 'provider'
                    : 'customer',
              ).toJson(),
              'isProvider': accountType == SelectedAccountType.provider,
            });
            print("Selected account type in cubit is: $accountType");
          } else {
            final message = response.data['message'] ??
                'Something went wrong, Please try again';
            emit(SignUpStateFailure(error: message));
          }
        },
        (error) {
          emit(SignUpStateFailure(error: error.toString()));
        },
      );
    } catch (e) {
      emit(SignUpStateFailure(error: e.toString()));
    }
  }
}
