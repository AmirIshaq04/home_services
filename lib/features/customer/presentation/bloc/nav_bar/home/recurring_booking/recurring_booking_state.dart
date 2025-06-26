import 'package:equatable/equatable.dart';

class RecurringBookingState extends Equatable {
  final bool isRecurring;
  final String? occurrence;
  final String? selectedDay;
  final DateTime? endDate;
  final DateTime focusDay;
  final DateTime selectedDayFromCalendar;
  final String? selectedTimeFromCalendar;

  const RecurringBookingState({
    this.isRecurring = false,
    this.occurrence,
    this.selectedDay,
    this.endDate,
   required this.selectedDayFromCalendar,
    this.selectedTimeFromCalendar,
    required this.focusDay,
  });

  RecurringBookingState copyWith({
    bool? isRecurring,
    DateTime ?focusDay,
    String? occurrence,
    String? selectedDay,
    DateTime? endDate,
    DateTime? selectedDayFromCalendar,
    String? selectedTimeFromCalendar,
  }) {
    return RecurringBookingState(
      focusDay: focusDay??this.focusDay,
      selectedDayFromCalendar:
          selectedDayFromCalendar ?? this.selectedDayFromCalendar,
      selectedTimeFromCalendar:
          selectedTimeFromCalendar ?? this.selectedTimeFromCalendar,
      isRecurring: isRecurring ?? this.isRecurring,
      occurrence: occurrence ?? this.occurrence,
      selectedDay: selectedDay ?? this.selectedDay,
      endDate: endDate ?? this.endDate,
    );
  }

  @override
  List<Object?> get props => [
        isRecurring,
        occurrence,
        selectedDay,
        endDate,
        selectedDayFromCalendar,
        selectedTimeFromCalendar
      ];
}
