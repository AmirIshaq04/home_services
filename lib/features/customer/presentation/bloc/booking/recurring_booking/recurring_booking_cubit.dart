import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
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
          endDate: DateTime.now(),
          selectedDay: DateTime.now(),
        ));

  final ScrollController scrollController = ScrollController();
  final List<String> frequencyOptions = ["Weekly", "Monthly"];
  String? _bookingErrorMessage;
  String? get bookingErrorMessage => _bookingErrorMessage;

  final List<String> weekDays = const [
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

  void setCount(int count) {
    final currentState = state as RecurringBookingCalendarState;
    emit(currentState.copyWith(count: count));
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

  void setWeekDays(List<String> days) {
    final currentState = state as RecurringBookingCalendarState;
    emit(currentState.copyWith(weekdays: days));
  }

  void setEndDate(DateTime endDate) {
    if (state is RecurringBookingCalendarState) {
      final currentState = state as RecurringBookingCalendarState;
      emit(currentState.copyWith(endDate: endDate));
    }
  }

  void initializeCalendarState({DateTime? focusDay, String? selectedTime}) {
    emit(RecurringBookingCalendarState(
      selectedDayFromCalendar: DateTime.now().add(Duration(days: 1)),
      focusDay: DateTime.now(),
      selectedTimeFromCalendar: "08:00 AM",
      endDate: DateTime.now(),
      selectedDay: DateTime.now(),
    ));
  }

  Future<void> createRecurringBooking({
    required String providerId,
    required String serviceId,
    required String type,
    required DateTime startDate,
    required DateTime endDate,
    required String startTime,
    required String instructions,
    required String amount,
    required String stripePaymentIntentId,
    required String summary,
  }) async {
    try {
      final currentState = state as RecurringBookingCalendarState;

      emit(RecurringBookingLoading());
      final savedUserString = StorageService.getValue(StorageKeys.user);

      if (savedUserString == null) {
        throw Exception('No user data found in storage');
      }

      final decodedJson = jsonDecode(savedUserString);

      if (decodedJson is! Map<String, dynamic>) {
        throw Exception('Invalid user data in storage');
      }

      final userModel = UserModel.fromJson(decodedJson);

      if (userModel.user == null || userModel.user?.id == null) {
        throw Exception('User info is incomplete in stored user model');
      }

      final customerId = userModel.user!.id!;
      final recurringDetails =
          (currentState.frequency != null && currentState.weekdays != null)
              ? RecurringDetailsModel(
                  frequency: currentState.frequency!.toLowerCase(),
                  days: currentState.weekdays!
                      .map((day) => day.toLowerCase())
                      .toList(),
                  occurances: 0,
                )
              : null;
      final model = RecurringBookingModel(
        summary: summary,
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
      kLog("[DEBUG] recurringDetails: $recurringDetails");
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
          navigationService.to(name: Routes.CUSTOMERNAVBAR);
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
