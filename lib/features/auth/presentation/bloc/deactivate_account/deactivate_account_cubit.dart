import 'package:beatask_flutter/features/auth/data/models/request/deactivate_account_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/deactivate_account_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeactivateAccountCubit extends Cubit<DeactivateAccountState> {
  final DeactivateAccountUsecase _deactivateAccountUsecase;
  DeactivateAccountCubit(this._deactivateAccountUsecase)
      : super(DeactivateAccountInitial());

  Future<void> deactivateYourAccount(
      {required String token,
      required String email,
      required String password}) async {
    emit(DeactivateAccountLoading());
    try {
      final model =
          DeactivateAccountRequestModel(email: email, password: password);
      final result = await _deactivateAccountUsecase.call(token, model);
      result.fold((respnse) {
        final msg = respnse.message?.toLowerCase() ?? '';
        if (respnse.statusCode == 200 && msg.contains("deactivated")) {
          emit(DeactivateAccountSuccess(
              respnse.message ?? "Account deactivated"));
        } else {
          emit(DeactivateAccountFailure(msg));
        }
      }, (err) {
        emit(DeactivateAccountFailure(err.message));
      });
    } catch (e) {
      emit(DeactivateAccountFailure(e.toString()));
    }
  }
}
