import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';
import 'package:beatask_flutter/features/stripe_feature/domain/usecases/create_stripe_account_usecase.dart';
import 'package:beatask_flutter/features/stripe_feature/presentation/bloc/stripe_feature/stripe_feature_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StripeFeatureCubit extends Cubit<StripeFeatureCubitState> {
  final CreateStripeAccountUsecase _usecase;
  StripeFeatureCubit(this._usecase) : super(StripeInitial());

  Future<void> createStripeAccount() async {
    try {
      emit(StripeLoading());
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
      final userId = userModel.user!.id!;
      print("user id in stripe");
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
