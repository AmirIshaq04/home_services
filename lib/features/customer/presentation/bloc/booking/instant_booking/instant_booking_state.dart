import 'package:equatable/equatable.dart';

abstract class InstantBookingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class InstantBookingInitial extends InstantBookingState {}

class InstantBookingLoading extends InstantBookingState {}

class InstantBookingSuccess extends InstantBookingState {
  final String customerId;
  final String providerId;
  final String serviceId;
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final String amount;
  final String stripePaymentIntentId;

  InstantBookingSuccess(
    this.customerId,
    this.providerId,
    this.serviceId,
    this.type,
    this.startDate,
    this.endDate,
    this.amount,
    this.stripePaymentIntentId,
  );

  InstantBookingSuccess copyWith({
    String? customerId,
    String? providerId,
    String? serviceId,
    String? type,
    String? amount,
    DateTime? startDate,
    DateTime? endDate,
    String? stripePaymentIntentId,
  }) {
    return InstantBookingSuccess(
      customerId ?? this.customerId,
      providerId ?? this.providerId,
      serviceId ?? this.serviceId,
      type ?? this.type,
      startDate ?? this.startDate,
      endDate ?? this.endDate,
      amount ?? this.amount,
      stripePaymentIntentId ?? this.stripePaymentIntentId,
    );
  }

  @override
  List<Object?> get props => [
        customerId,
        providerId,
        serviceId,
        type,
        startDate,
        endDate,
        amount,
        stripePaymentIntentId,
      ];
}

class InstantBookingFailure extends InstantBookingState {
  final String message;

  InstantBookingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
