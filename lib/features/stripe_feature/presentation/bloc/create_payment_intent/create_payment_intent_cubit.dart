import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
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
    required String providerId,
    required String serviceId,
  }) async {
    try {
      emit(CreatePaymentIntentLoading());

      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(),
        ),
      );
       final savedUserString = StorageService.getValue(StorageKeys.user);

      if (savedUserString == null) {
        throw Exception('No user data found in storage');
      }

      final decodedJson = jsonDecode(savedUserString);

      if (decodedJson is! Map<String, dynamic>) {
        throw Exception('Invalid user data in storage');
      }

      final userModel = UserModel.fromJson(decodedJson);

      if (userModel.user == null || userModel.user?.id == null) {
        throw Exception('User info is incomplete in stored user model');
      }

      final customerId = userModel.user!.id!;

      final model = CreatePaymentIntentModel(
        amount: amount,
        paymentMethodId: paymentMethod.id,
        providerId: providerId,
        userId: customerId,
        serviceId: serviceId,
      );
      final result = await _usecase.call(model);

      result.fold((response) async {
        if (response.statusCode == 200) {
          final clientSecret = response.data['clientSecret'];
          final stripepaymentIntentId = response.data['paymentIntentId']; 
          print("client secret: $clientSecret");
          print("payment intent id: $stripepaymentIntentId");

          emit(CreatePaymentIntentSuccess(
            amount,
            paymentMethod.id,
            providerId,
            clientSecret,
             stripepaymentIntentId,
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
