import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/stripe_feature/data/datasources/stripe_datasource.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/create_subscription_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_subscription_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/create_subscription/create_subscription_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateSubscriptionCubit extends Cubit<CreateSubscriptionState> {
  final StripeDatasource _datasource;
  final CreateSubscriptionUsecase _usecase;
  CreateSubscriptionCubit(this._datasource, this._usecase)
      : super(CreateSubscriptionInitial());

  void selectedType(SelectedSubscriptionType? type) {
    if (state is CreateSubscriptionSuccess) {
      final current = state as CreateSubscriptionSuccess;
      emit(current.copyWith(selected: type));
    } else {
      emit(CreateSubscriptionSuccess("", "", "", type));
    }
  }

  //
  Future<void> createSubscription({
    required String userId,
    required String plan,
    required String paymentMethodId,
  }) async {
    try {
      emit(CreateSubscriptionLoading());
      final model = CreateSubscriptionModel(
          userId: userId, plan: plan, paymentMethodId: paymentMethodId);
      final result = await _usecase.call(model);
      result.fold((response) {
        final message = response.message?.toLowerCase();
        final error = response.error;

        if (message == "success") {
          emit(
            CreateSubscriptionSuccess(
              paymentMethodId,
              plan,
              userId,
              (state is CreateSubscriptionSuccess)
                  ? (state as CreateSubscriptionSuccess).selected
                  : null,
            ),
          );
        } else {
          emit(CreateSubscriptionFailure(
            error ?? "Subscription creation failed",
          ));
        }
      }, (err) {
        emit(CreateSubscriptionFailure(err.message));
        kLog(err.message.toString());
      });
    } catch (e) {
      kLog(e.toString());
      emit(CreateSubscriptionFailure(e.toString()));
    }
  }
}
