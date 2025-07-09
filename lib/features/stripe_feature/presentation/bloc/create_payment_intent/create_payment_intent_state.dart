// import 'package:equatable/equatable.dart';

// abstract class CreatePaymentIntentState extends Equatable {
//   @override
//   List<Object?> get props => [];
// }

// class CreatePaymentIntentInitial extends CreatePaymentIntentState {}

// class CreatePaymentIntentLoading extends CreatePaymentIntentState {}

// class CreatePaymentIntentSuccess extends CreatePaymentIntentState {
//   final String amount;
//   final String userId;
//   final String providerId;
//   final String paymentethodId;

//   CreatePaymentIntentSuccess(
//       this.amount, this.paymentethodId, this.providerId, this.userId);
//   CreatePaymentIntentSuccess copyWith({
//     String? amount,
//     String? userId,
//     String? providerId,
//     String? paymentethodId,
//   }) {
//     return CreatePaymentIntentSuccess(
//       amount ?? this.amount,
//       paymentethodId ?? this.paymentethodId,
//       providerId ?? this.providerId,
//       userId ?? this.userId,
//     );
//   }

//   @override
//   List<Object?> get props => [
//         userId,
//         amount,
//       ];
// }

// class CreatePaymentIntentFailure extends CreatePaymentIntentState {
//   final String message;
//   CreatePaymentIntentFailure(this.message);

//   @override
//   List<Object?> get props => [message];
// }

import 'package:equatable/equatable.dart';

abstract class CreatePaymentIntentState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreatePaymentIntentInitial extends CreatePaymentIntentState {}

class CreatePaymentIntentLoading extends CreatePaymentIntentState {}

class CreatePaymentIntentSuccess extends CreatePaymentIntentState {
  final String amount;
  final String userId;
  final String providerId;
  final String paymentMethodId;
  final String clientSecret;
  final String stripePaymentIntentId;

  CreatePaymentIntentSuccess(this.amount, this.paymentMethodId, this.providerId,
      this.userId, this.clientSecret, this.stripePaymentIntentId);

  CreatePaymentIntentSuccess copyWith({
    String? amount,
    String? userId,
    String? providerId,
    String? paymentMethodId,
    String? clientSecret,
    String? stripePaymentIntentId,
  }) {
    return CreatePaymentIntentSuccess(
      amount ?? this.amount,
      paymentMethodId ?? this.paymentMethodId,
      providerId ?? this.providerId,
      userId ?? this.userId,
      clientSecret ?? this.clientSecret,
     stripePaymentIntentId??this.stripePaymentIntentId,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        amount,
        providerId,
        paymentMethodId,
        clientSecret,
        stripePaymentIntentId,
      ];
}

class CreatePaymentIntentFailure extends CreatePaymentIntentState {
  final String message;

  CreatePaymentIntentFailure(this.message);

  @override
  List<Object?> get props => [message];
}
