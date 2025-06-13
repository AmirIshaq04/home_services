import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'create_payment_intent_state.dart';
import '../../../domain/usecases/create_payment_intent_usecase.dart';
import '../../../data/models/create_payment_intent_model.dart';
import 'package:beatask_flutter/core/services/log/log.dart';

class CreatePaymentIntentCubit extends Cubit<CreatePaymentIntentState> {
  final CreatePaymentIntentUsecase _usecase;
  CreatePaymentIntentCubit(this._usecase) : super(CreatePaymentIntentInitial());

  Future<void> startStripePayment({
    required String amount,
    required String userId,
    required String providerId,
  }) async {
    try {
      emit(CreatePaymentIntentLoading());

      ///  Create Payment Method
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ),
      );

      ///  Call backend to create PaymentIntent with manual capture
      final model = CreatePaymentIntentModel(
        amount: amount,
        paymentMethodId: paymentMethod.id,
        providerId: providerId,
        userId: userId,
      );
      final result = await _usecase.call(model);

      result.fold((response) async {
        if (response.statusCode == 200) {
          final clientSecret = response.data['clientSecret'];
          print("client secret in payment-intent$clientSecret");

          ///  Confirm payment (authorize only, not capture)
          await Stripe.instance.confirmPayment(
            paymentIntentClientSecret: clientSecret,
            data: PaymentMethodParams.cardFromMethodId(
              paymentMethodData: PaymentMethodDataCardFromMethod(
                paymentMethodId: paymentMethod.id,
              ),
            ),
          );

          emit(CreatePaymentIntentSuccess(
            amount,
            paymentMethod.id,
            providerId,
            userId,
            clientSecret,
          ));
        } else {
          emit(CreatePaymentIntentFailure("Failed to create PaymentIntent"));
        }
      }, (error) {
        emit(CreatePaymentIntentFailure(error.message));
        kLog("Stripe error: ${error.message}");
      });
    } catch (e) {
      emit(CreatePaymentIntentFailure(e.toString()));
      kLog("Stripe exception: $e");
    }
  }
}
