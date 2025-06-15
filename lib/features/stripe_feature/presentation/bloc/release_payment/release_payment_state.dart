import 'package:equatable/equatable.dart';

abstract class ReleasePaymentState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ReleasePaymentInitial extends ReleasePaymentState {}

class ReleasePaymentLoading extends ReleasePaymentState {}

class ReleasePaymentSuccess extends ReleasePaymentState {
  final String paymentIntentId;
  ReleasePaymentSuccess(this.paymentIntentId);

  @override
  List<Object?> get props => [paymentIntentId];
}

class ReleasePaymentFailure extends ReleasePaymentState {
  final String message;
  ReleasePaymentFailure(this.message);

  @override
  List<Object?> get props => [message];
}
