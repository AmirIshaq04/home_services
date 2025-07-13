import 'package:equatable/equatable.dart';

abstract class CalendarBookingState extends Equatable {
  @override
  List<Object?> get props => [];
}
class CalendarBookingCalendarState extends CalendarBookingState {
  final DateTime selectedDayFromCalendar;
  final DateTime focusDay;
  final String selectedTimeFromCalendar;

  CalendarBookingCalendarState({
   required this.selectedDayFromCalendar,
    required this.focusDay,
   required this.selectedTimeFromCalendar,
  });

  CalendarBookingCalendarState copyWith({
    DateTime? selectedDayFromCalendar,
    DateTime? focusDay,
    String? selectedTimeFromCalendar,
  }) {
    return CalendarBookingCalendarState(
      selectedDayFromCalendar:
          selectedDayFromCalendar ?? this.selectedDayFromCalendar,
      focusDay: focusDay ?? this.focusDay,
      selectedTimeFromCalendar:
          selectedTimeFromCalendar ?? this.selectedTimeFromCalendar,
    );
  }

  @override
  List<Object?> get props => [
        selectedDayFromCalendar,
        focusDay,
        selectedTimeFromCalendar,
      ];
}

class CalendarBookingLoading extends CalendarBookingState {}

class CalendarBookingSuccess extends CalendarBookingState {
  final String customerId;
  final String providerId;
  final String serviceId;
  final String type;
  final String amount;
  final DateTime startDate;
  final DateTime endDate;
  final String startTime;
  final String instructions;
  final String stripePaymentIntentId;

  CalendarBookingSuccess(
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

  CalendarBookingSuccess copyWith({
    String? customerId,
    String? providerId,
    String? serviceId,
    String? type,
    String? amount,
    DateTime? startDate,
    DateTime? endDate,
    String? startTime,
    String? instructions,
    String? stripePaymentIntentId,
  }) {
    return CalendarBookingSuccess(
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
class CalendarBookingFailure extends CalendarBookingState {
  final String message;

  CalendarBookingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
