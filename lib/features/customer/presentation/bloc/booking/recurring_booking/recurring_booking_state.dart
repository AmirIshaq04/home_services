import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_details_model.dart';
import 'package:equatable/equatable.dart';

abstract class RecurringBookingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RecurringBookingCalendarState extends RecurringBookingState {
  final String? frequency;
  final bool isRecurring;
  final List<String>? weekdays;
  final DateTime endDate;
  final DateTime selectedDay;
  final DateTime selectedDayFromCalendar;
  final DateTime focusDay;
  final String selectedTimeFromCalendar;
  final RecurringDetailsModel? recurringDetails;
  final int? count;
  RecurringBookingCalendarState(
      {this.frequency,
      this.isRecurring = false,
      this.weekdays,
      required this.selectedDayFromCalendar,
      required this.endDate,
      required this.selectedDay,
      required this.focusDay,
      required this.selectedTimeFromCalendar,
      this.recurringDetails,
      this.count});

  RecurringBookingCalendarState copyWith({
    final String? frequency,
    bool? isRecurring,
    final List<String>? weekdays,
    DateTime? selectedDayFromCalendar,
    DateTime? endDate,
    DateTime? selectedDay,
    DateTime? focusDay,
    String? selectedTimeFromCalendar,
    RecurringDetailsModel? recurringDetails,
    int?count,
  }) {
    return RecurringBookingCalendarState(
      frequency: frequency ?? this.frequency,
      isRecurring: isRecurring ?? this.isRecurring,
      weekdays: weekdays ?? this.weekdays,
      selectedDayFromCalendar:
          selectedDayFromCalendar ?? this.selectedDayFromCalendar,
      endDate: endDate ?? this.endDate,
      selectedDay: selectedDay ?? this.selectedDay,
      focusDay: focusDay ?? this.focusDay,
      selectedTimeFromCalendar:
          selectedTimeFromCalendar ?? this.selectedTimeFromCalendar,
      recurringDetails: recurringDetails ?? this.recurringDetails,
      count: count??this.count,
    );
  }

  @override
  List<Object?> get props => [
        frequency,
        selectedDayFromCalendar,
        focusDay,
        selectedTimeFromCalendar,
        endDate,
        selectedDay,
        isRecurring,
        weekdays,
        recurringDetails,
        count,
      ];
}

class RecurringBookingLoading extends RecurringBookingState {}

class RecurringBookingSuccess extends RecurringBookingState {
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
  final RecurringDetailsModel? recurringDetails;

  RecurringBookingSuccess(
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
    this.recurringDetails,
  );

  RecurringBookingSuccess copyWith({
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
    RecurringDetailsModel? recurringDetails,
  }) {
    return RecurringBookingSuccess(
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
      recurringDetails ?? this.recurringDetails,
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
        recurringDetails
      ];
}

class CalendarBookingFailure extends RecurringBookingState {
  final String message;

  CalendarBookingFailure(this.message);

  @override
  List<Object?> get props => [message];
}
