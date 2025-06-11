import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_payment_intent_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_payment_intent/create_payment_intent_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePaymentIntentCubit extends Cubit {
  final CreatePaymentIntentUsecase _usecase;
  CreatePaymentIntentCubit(this._usecase) : super(CreatePaymentIntentInitial());

  Future<void> createPaymentIntent({
    required String amount,
    required String userId,
    required String providerId,
    required String paymentethodId,
  }) async {
    try {
      emit(CreatePaymentIntentLoading());
      final model = CreatePaymentIntentModel(
          amount: amount,
          paymentethodId: paymentethodId,
          providerId: providerId,
          userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        if (response.statusCode == 200) {
          print("payment success");
          final clientSecret = response.data['clientSecret'];
          emit(CreatePaymentIntentSuccess(
              amount, paymentethodId, providerId, userId, clientSecret));
        } else {
          emit(CreatePaymentIntentFailure("Failed to get client secret"));
        }
      }, (err) {
        emit(CreatePaymentIntentFailure(err.message));
        kLog(err.message.toString());
        print("error in err");
      });
    } catch (e) {
      kLog(e.toString());
        print("error in e$e");
      emit(CreatePaymentIntentFailure(e.toString()));
    }
  }
}
