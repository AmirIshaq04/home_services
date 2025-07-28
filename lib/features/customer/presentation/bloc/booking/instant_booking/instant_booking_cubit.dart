import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/instant_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:beatask_flutter/core/services/log/log.dart';

class InstantBookingCubit extends Cubit<InstantBookingState> {
  final InstantBookingUsecase _usecase;
  InstantBookingCubit(this._usecase)
      : super(InstantBookingCalendarState(
          focusDay: DateTime.now(),
          selectedTimeFromCalendar: "08:00 AM",
        ));

  void initializeCalendarState({DateTime? focusDay, String? selectedTime}) {
    emit(InstantBookingCalendarState(
      focusDay: focusDay ?? DateTime.now(),
      selectedTimeFromCalendar: selectedTime ?? "08:00 AM",
    ));
  }

  void selectDayFromCalendar(DateTime selectedDay, DateTime focusedDay) {
    final current = state as InstantBookingCalendarState;
    emit(current.copyWith(
      selectedDayFromCalendar: selectedDay,
      focusDay: focusedDay,
    ));
  }

  void selectTime(String time) {
    final current = state as InstantBookingCalendarState;
    emit(current.copyWith(selectedTimeFromCalendar: time));
  }

  Future<void> createInstantBooking({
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
      emit(InstantBookingLoading());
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
      final model = InstantBookingModel(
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
          emit(InstantBookingSuccess(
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
          emit(InstantBookingFailure("Failed to create Booking"));
        }
      }, (error) {
        emit(InstantBookingFailure(error.message));
        kLog("Stripe error: ${error.message}");
      });
    } catch (e) {
      emit(InstantBookingFailure(e.toString()));
      kLog("Stripe exception: $e");
    }
  }
}
