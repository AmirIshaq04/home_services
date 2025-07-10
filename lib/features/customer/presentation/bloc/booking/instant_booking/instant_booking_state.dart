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
  final String amount;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime startTime;
  final String instructions;
  final String stripePaymentIntentId;

  InstantBookingSuccess(
    this.customerId,
    this.providerId,
    this.serviceId,
    this.type,
    this.amount,
    this.startDate,
    this.endDate,
    this.startTime,
    this.instructions,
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
    DateTime? startTime,
    String? instructions,
    String? stripePaymentIntentId,
  }) {
    return InstantBookingSuccess(
      customerId ?? this.customerId,
      providerId ?? this.providerId,
      serviceId ?? this.serviceId,
      type ?? this.type,
      amount ?? this.amount,
      startDate ?? this.startDate,
      endDate ?? this.endDate,
      startTime ?? this.startTime,
      instructions ?? this.instructions,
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
        startTime,
        instructions,
        stripePaymentIntentId,
      ];
}

class InstantBookingFailure extends InstantBookingState {
  final String message;

  InstantBookingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
