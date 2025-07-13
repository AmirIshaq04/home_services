import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_booking_model.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_details_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/recurring_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/recurring_booking/recurring_booking_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecurringBookingCubit extends Cubit<RecurringBookingState> {
  final RecurringBookingUsecase _bookingUsecase;
  RecurringBookingCubit(this._bookingUsecase)
      : super(RecurringBookingCalendarState(
          selectedDayFromCalendar: DateTime.now().add(Duration(days: 1)),
          focusDay: DateTime.now(),
          selectedTimeFromCalendar: "08:00 AM",
          endDate: DateTime.now().add(Duration(days: 1)),
          selectedDay: DateTime.now().add(Duration(days: 1)),
        ));

  final ScrollController scrollController = ScrollController();
  final List<String> frequencyOptions = ["Weekly", "Monthly"];
  String? _bookingErrorMessage;
  String? get bookingErrorMessage => _bookingErrorMessage;
  int selectedOccurance = 2;
  final List<String> occurancesOption = const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];


  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Future<void> close() {
    scrollController.dispose();
    return super.close();
  }

  void selectDayFromCalendar(
      DateTime selectedDayFromCalendar, DateTime focusDay) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(
        selectedDayFromCalendar: selectedDayFromCalendar,
        focusDay: focusDay,
      ));
    }
  }

  void setRecurringDetails(RecurringDetailsModel details) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(recurringDetails: details));
    }
  }

  void selectTime(String time) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(selectedTimeFromCalendar: time));
    }
  }

  void toggleRecurring(bool value) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(isRecurring: value));
    }
  }

  void setFrequency(String frequency) {
    final currentState = state as RecurringBookingCalendarState;
    emit(currentState.copyWith(frequency: frequency));
  }

  void setOccurances( String count) {
    final currentState = state as RecurringBookingCalendarState;
    emit(currentState.copyWith(occurances: count));
  }

  void setEndDate(DateTime endDate) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(endDate: endDate));
    }
  }

  Future<void> createRecurringBooking({
    required String customerId,
    required String providerId,
    required String serviceId,
    required String type,
    required DateTime startDate,
    required DateTime endDate,
    required String startTime,
    required String instructions,
    required String amount,
    required String stripePaymentIntentId,
  }) async {
    try {
      final currentState = state as RecurringBookingCalendarState;

      emit(RecurringBookingLoading());
      final recurringDetails =
          (currentState.occurances != null && currentState.frequency != null)
              ? RecurringDetailsModel(
                  occurances: currentState.occurances!,
                  frequency: currentState.frequency!,
                )
              : null;
      final model = RecurringBookingModel(
        customerId: customerId,
        providerId: providerId,
        serviceId: serviceId,
        type: type,
        startTime: startTime,
        instructions: instructions,
        startDate: startDate,
        endDate: endDate,
        amount: amount,
        stripePaymentIntentId: stripePaymentIntentId,
        recurringDetails: recurringDetails,
      );
      print("[DEBUG] recurringDetails: ${recurringDetails}");
      final result = await _bookingUsecase.call(model);

      result.fold((response) async {
        if (response.statusCode == 201) {
          emit(RecurringBookingSuccess(
            customerId,
            providerId,
            serviceId,
            type,
            amount,
            startDate,
            endDate,
            startTime,
            instructions,
            stripePaymentIntentId,
            recurringDetails,
          ));
        } else {
          emit(RecurringBookingCalendarState(
            endDate: currentState.endDate,
            selectedDay: currentState.selectedDay,
            selectedDayFromCalendar: startDate,
            focusDay: DateTime.now(),
            selectedTimeFromCalendar: startTime,
          ));
          _bookingErrorMessage = response.data['error'] ?? "Booking failed";
        }
      }, (error) {
        emit(RecurringBookingCalendarState(
          endDate: currentState.endDate,
          selectedDay: currentState.selectedDay,
          selectedDayFromCalendar: startDate,
          focusDay: DateTime.now(),
          selectedTimeFromCalendar: startTime,
        ));
        _bookingErrorMessage = kLog("error: ${error.message}");
      });
    } catch (e) {
      final currentState = state as RecurringBookingCalendarState;
      emit(RecurringBookingCalendarState(
        endDate: currentState.endDate,
        selectedDay: currentState.selectedDay,
        selectedDayFromCalendar: startDate,
        focusDay: DateTime.now(),
        selectedTimeFromCalendar: startTime,
      ));

      kLog("exception: $e");
    }
  }
}
