import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_stripe_account_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StripeFeatureCubit extends Cubit<StripeFeatureCubitState> {
  final CreateStripeAccountUsecase _usecase;
  StripeFeatureCubit(this._usecase) : super(StripeInitial());

  Future<void> createStripeAccount({required String userId}) async {
    try {
      emit(StripeLoading());
      final model = StripeCreateAccountModel(userId: userId);
      final result = await _usecase.call(model);
      result.fold((response) {
        if (response.accountId != null) {
          print("here the success response ${response.accountId}");
          emit(StripeSuccess(response.accountId!));
          print("account created");
        } else {
          print("not created");
          emit(StripeFailure("Account ID not returned"));
        }
      }, (err) {
        print("${err.message}");
        emit(StripeFailure(err.message.toString()));
      });
    } catch (e) {
      print("e${e}");
      emit(StripeFailure(e.toString()));
    }
  }
}
