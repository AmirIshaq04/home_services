import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/capture_payment_models.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/release_payment_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/release_payment/release_payment_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class ReleasePaymentCubit extends Cubit<ReleasePaymentState> {
  final ReleasePaymentUsecase _usecase;
  ReleasePaymentCubit(this._usecase) : super((ReleasePaymentInitial()));

  Future<void> releasePayment({required String paymentIntentId}) async {
    final progress = ProgressHUD.of(navigationService.context);
    try {
      emit(ReleasePaymentLoading());
      kLog(" Sending paymentIntentId: $paymentIntentId");
      final model = CapturePaymentModels(paymentIntentId: paymentIntentId);
      progress?.show();
      final result = await _usecase.call(model);

      result.fold(
        (response) {
          progress?.dismiss();
          final isSuccess =
              response.statusCode == 200 && response.data["success"] == true;
          final paymentIntentId = response.data["paymentIntent"]?["id"];
          if (isSuccess && paymentIntentId != null) {
            kLog("Here is the paymentIntentId $paymentIntentId");
            emit(ReleasePaymentSuccess(paymentIntentId));
          } else {
            emit(ReleasePaymentFailure("Unexpected response"));
          }
        },
        (err) {
          progress?.dismiss();
          final isAlreadyCaptured =
              err.message.contains("already been captured");
          if (isAlreadyCaptured) {
            emit(ReleasePaymentFailure(
                "This payment has already been captured."));
          } else {
            emit(ReleasePaymentFailure(err.message));
          }
        },
      );
    } catch (e) {
      progress?.dismiss();
      kLog("e$e");
      emit(ReleasePaymentFailure(e.toString()));
    }
  }
}
