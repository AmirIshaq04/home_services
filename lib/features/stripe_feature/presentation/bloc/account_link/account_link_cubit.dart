import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_account_link_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/stripe_account_link_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/account_link/account_link_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountLinkCubit extends Cubit<AccountLinkState> {
  final StripeAccountLinkUsecase _usecase;
  AccountLinkCubit(this._usecase) : super((AccountLinkInitial()));

  Future<void> accountLink({required String userId}) async {
    try {
      emit(AccountLinkLoading());
         kLog("🔍 Sending userId: $userId"); // ✅ Log the userId before sending
      final model = StripeAccountLinkModel(userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        final url = response.data['url'];
        if (url != null && url is String && url.isNotEmpty) {
          kLog("Here is the url$url");
          emit(AccountLinkSuccess(url));
        }
      }, (err) {
        kLog(err.message);
        emit(AccountLinkFailure(err.message.toString()));
      });
    } catch (e) {
      kLog("e$e");
      emit(AccountLinkFailure(e.toString()));
    }
  }
}
