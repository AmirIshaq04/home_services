import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/recurring_booking/recurring_booking_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
class RecurringBookingCubit extends Cubit<RecurringBookingState> {
  RecurringBookingCubit()
      : super(RecurringBookingState(
          selectedDayFromCalendar: DateTime.now(),
          focusDay: DateTime.now(),
        ));
  final ScrollController scrollController = ScrollController();
  final List<String> occuranceOptions = ["Weekly", "Mothly"];

  final List<String> weeklyDays = const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  void scrollToTop() {
    scrollController.animateTo(0,
        duration: Duration(microseconds: 400), curve: Curves.easeInOut);
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }

  void selectDayFromCalendar(
      DateTime selectedDayFromCalendar, DateTime focusDay) {
    emit(
      state.copyWith(
          selectedDayFromCalendar: selectedDayFromCalendar, focusDay: focusDay),
    );
  }

  void selectTime(String time) {
    emit(
      state.copyWith(selectedTimeFromCalendar: time),
    );
  }

  void toggleReurring(bool value) {
    emit(state.copyWith(isRecurring: value));
  }

  void selectOccurance(String occurance) {
    emit(state.copyWith(occurrence: occurance));
  }

  void selectDay(String day) {
    emit(state.copyWith(selectedDay: day));
  }

  void endDate(DateTime endDate) {
    emit(state.copyWith(endDate: endDate));
  }
}
