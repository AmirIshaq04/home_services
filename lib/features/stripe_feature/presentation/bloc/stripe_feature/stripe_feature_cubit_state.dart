import 'package:equatable/equatable.dart';
import 'package:beatask_flutter/features/stripe_feature/data/models/stripe_create_account_model.dart';

abstract class StripeFeatureCubitState extends Equatable {
  @override
  List<Object?> get props => [];
}

class StripeInitial extends StripeFeatureCubitState {}

class StripeLoading extends StripeFeatureCubitState {}

class StripeSuccess extends StripeFeatureCubitState {
  final String accountId;
  StripeSuccess(this.accountId);

  @override
  List<Object?> get props => [accountId];
}

class StripeFailure extends StripeFeatureCubitState {
  final String message;
  StripeFailure(this.message);

  @override
  List<Object?> get props => [message];
}
