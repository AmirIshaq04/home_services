import 'package:beatask_flutter/features/auth/data/models/request/delete_account_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/delete_account_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/delete_account/delete_account_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState> {
  final DeleteAccountUsecase _usecase;
  DeleteAccountCubit(this._usecase) : super(DeleteAccountInitial());

  Future<void> deleteYourAccount(
      {required String token,
      required String email,
      required String password}) async {
    emit(DeleteAccountLoading());
    try {
      final model = DeleteAccountRequestModel(email: email, password: password);
      final result = await _usecase.call(token, model);
      result.fold((respnse) {
        final msg = respnse.message?.toLowerCase() ?? '';
        if (respnse.statusCode == 200 && msg.contains("deleted")) {
          emit(DeleteAccountSuccess(respnse.message ?? "Account deleted"));
        } else {
          emit(DeleteAccountFailure(msg));
        }
      }, (err) {
        emit(DeleteAccountFailure(err.message));
      });
    } catch (e) {
      emit(DeleteAccountFailure(e.toString()));
    }
  }
}
