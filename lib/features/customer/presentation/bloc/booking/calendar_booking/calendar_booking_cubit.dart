import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/customer/data/models/calendar_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/calendar_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/calendar_booking/calendar_booking_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:beatask_flutter/core/services/log/log.dart';

class CalendarBookingCubit extends Cubit<CalendarBookingState> {
  final CalendarBookingUsecase _usecase;
  CalendarBookingCubit(this._usecase)
      : super(CalendarBookingCalendarState(
          selectedDayFromCalendar: DateTime.now().add(Duration(days: 1)),
          focusDay: DateTime.now(),
          selectedTimeFromCalendar: "08:00 AM",
        ));
  String? _bookingErrorMessage;
  String? get bookingErrorMessage => _bookingErrorMessage;

  void selectDayFromCalendar(DateTime selectedDay, DateTime focusedDay) {
    final current = state as CalendarBookingCalendarState;
    emit(current.copyWith(
      selectedDayFromCalendar: selectedDay,
      focusDay: focusedDay,
    ));
  }

  void selectTime(String time) {
    final current = state as CalendarBookingCalendarState;
    emit(current.copyWith(selectedTimeFromCalendar: time));
  }

  void initializeCalendarState({DateTime? focusDay, String? selectedTime}) {
    emit(CalendarBookingCalendarState(
      selectedDayFromCalendar: DateTime.now().add(Duration(days: 1)),
      focusDay: focusDay ?? DateTime.now(),
      selectedTimeFromCalendar: selectedTime ?? "08:00 AM",
    ));
  }

  Future<void> createCalendarBooking({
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
      emit(CalendarBookingLoading());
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
      final model = CalendarBookingModel(
          customerId: customerId,
          providerId: providerId,
          serviceId: serviceId,
          startTime: startTime,
          instructions: instructions,
          type: type,
          startDate: startDate,
          endDate: endDate,
          amount: amount,
          stripePaymentIntentId: stripePaymentIntentId);

      final result = await _usecase.call(model);

      result.fold((response) async {
        if (response.statusCode == 201) {
          emit(CalendarBookingSuccess(
              customerId,
              providerId,
              serviceId,
              type,
              amount,
              startDate,
              endDate,
              startTime,
              instructions,
              stripePaymentIntentId));
          navigationService.to(name: Routes.CUSTOMERNAVBAR);
        } else {
          emit(CalendarBookingCalendarState(
            selectedDayFromCalendar: startDate,
            focusDay: DateTime.now(),
            selectedTimeFromCalendar: startTime,
          ));
          _bookingErrorMessage = response.data['error'] ?? "Booking failed";
        }
      }, (error) {
        emit(CalendarBookingCalendarState(
          selectedDayFromCalendar: startDate,
          focusDay: DateTime.now(),
          selectedTimeFromCalendar: startTime,
        ));
        _bookingErrorMessage = kLog("Stripe error: ${error.message}");
      });
    } catch (e) {
      emit(CalendarBookingCalendarState(
        selectedDayFromCalendar: startDate,
        focusDay: DateTime.now(),
        selectedTimeFromCalendar: startTime,
      ));

      kLog("Stripe exception: $e");
    }
  }
}
