import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/datasources/stripe_datasource.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_subscription_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

class CreateSubscriptionCubit extends Cubit<CreateSubscriptionState> {
  final StripeDatasource _datasource;
  final CreateSubscriptionUsecase _usecase;

  CreateSubscriptionCubit(this._datasource, this._usecase)
      : super(CreateSubscriptionSuccess(
            "", "", "", SelectedSubscriptionType.basic));

  void selectedType(SelectedSubscriptionType? type) {
    if (state is CreateSubscriptionSuccess) {
      final current = state as CreateSubscriptionSuccess;
      emit(current.copyWith(selected: type));
    }
  }

//   Future<void> createSubscription({
//     required String userId,
//     required String plan,
//     required String paymentMethodId,
//   }) async {
//     try {
//       emit(CreateSubscriptionLoading());

//       final model = CreateSubscriptionModel(
//         userId: userId,
//         plan: plan,
//         paymentMethodId: paymentMethodId,
//       );
//       print("selected plan in cubit$model.plan");

//       final result = await _usecase.call(model);

//      // Inside the `result.fold` success block
// result.fold((response) async {
//   final data = response.data;
//   final error = response.error;

//   if (error != null || data['error'] != null) {
//     final errorMsg = error ?? data['error'] ?? "Subscription creation failed";
//     emit(CreateSubscriptionFailure(errorMsg));
//     return;
//   }

//   // ✅ Add these here
//   final requiresAction = data['requiresAction'] == true;
//   final clientSecret = data['clientSecret'];
//   print("requiresAction: $requiresAction, clientSecret: $clientSecret");
//   print("Subscription created successfully with ID: ${data['subscriptionId']}");

//   if (requiresAction && clientSecret != null) {
//     try {
//       print("in try and success");
//       await Stripe.instance.confirmPayment(
//         paymentIntentClientSecret: clientSecret,
//         data: PaymentMethodParams.cardFromMethodId(
//           paymentMethodData: PaymentMethodDataCardFromMethod(
//             paymentMethodId: paymentMethodId,
//           ),
//         ),
//       );
//     } catch (e) {
//       emit(CreateSubscriptionFailure("Payment confirmation failed: $e"));
//       return;
//     }
//   }

//   emit(CreateSubscriptionSuccess(
//     paymentMethodId,
//     plan,
//     userId,
//     (state is CreateSubscriptionSuccess)
//         ? (state as CreateSubscriptionSuccess).selected
//         : null,
//   ));
// }, (err) {
//   emit(CreateSubscriptionFailure(err.message));
//   kLog(err.message.toString());
// });

//     } catch (e) {
//       kLog(e.toString());
//       print("err e${e}");
//       emit(CreateSubscriptionFailure(e.toString()));
//     }
//   }
}
