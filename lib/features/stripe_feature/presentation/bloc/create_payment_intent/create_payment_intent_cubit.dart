import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_cubit.dart';
import 'package:flutter/widgets.dart';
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
    required String serviceId,
    required String amountForBooking,
    required String customerId,
    required String providerIdForBooking,
    required String serviceIdForBooking,
    required String type,
   
    required DateTime startDate,
    required DateTime endDate,
    required BuildContext context,
  }) async {
    try {
      emit(CreatePaymentIntentLoading());

      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ),
      );

      final model = CreatePaymentIntentModel(
        amount: amount,
        paymentMethodId: paymentMethod.id,
        providerId: providerId,
        userId: userId,
        serviceId: serviceId,
      );
      final result = await _usecase.call(model);

      result.fold((response) async {
        if (response.statusCode == 200) {
          final clientSecret = response.data['clientSecret'];
          final paymentIntentId = response.data['paymentIntentId']; // 👈 this!

          print("client secret: $clientSecret");
          print("payment intent id: $paymentIntentId");

          context.read<InstantBookingCubit>().createInstantBooking(
                customerId: customerId,
                providerId: providerIdForBooking,
                serviceId: serviceIdForBooking,
                type: type,
                startDate: startDate,
                endDate: endDate,
                amount: amountForBooking,
                stripePaymentIntentId: paymentIntentId,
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
