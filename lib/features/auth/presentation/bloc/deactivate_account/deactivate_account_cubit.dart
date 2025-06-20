import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/deactivate_account_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/deactivate_account/deactivate_account_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class DeactivateAccountCubit extends Cubit<DeactivateAccountState> {
  final DeactivateAccountUsecase _deactivateAccountUsecase;
  DeactivateAccountCubit(this._deactivateAccountUsecase)
      : super(DeactivateAccountInitial());

  Future<void> deactivateYourAccount(String token) async {
    final progress = ProgressHUD.of(navigationService.context);
    try {
      progress?.show();
      FocusManager.instance.primaryFocus?.unfocus();
      final result = await _deactivateAccountUsecase.call(token);
      result.fold((respnse) {
        progress?.dismiss();
        final msg = respnse.message?.toLowerCase() ?? '';
        if (respnse.statusCode == 200 && msg.contains("deactivated")) {
          emit(DeactivateAccountSuccess(
              respnse.message ?? "Account deactivated"));
          toast(respnse.message ?? "Account deactivated");
       
          navigationService.replaceAll(name: Routes.ONBOARDING);
        } else {
          emit(DeactivateAccountFailure("Unexpected response"));
          toast("Something went wrong");
        }
      }, (err) {
        progress?.dismiss();
        emit(DeactivateAccountFailure(err.message.toString()));
        toast(err.message.toString());
     
      });
    } catch (e) {
      progress?.dismiss();
   
      emit(DeactivateAccountFailure(e.toString()));
      toast(e.toString());
    }
  }
}
