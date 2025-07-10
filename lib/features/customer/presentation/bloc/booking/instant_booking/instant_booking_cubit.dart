import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/usecases/instant_booking_usecase.dart';
import 'package:beatask_flutter/features/customer/presentation/bloc/booking/instant_booking/instant_booking_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:beatask_flutter/core/services/log/log.dart';

class InstantBookingCubit extends Cubit<InstantBookingState> {
  final InstantBookingUsecase _usecase;
  InstantBookingCubit(this._usecase)
      : super(InstantBookingCalendarState(focusDay: DateTime.now()));
      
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
      emit(InstantBookingLoading());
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
        } else {
          emit(InstantBookingFailure("Failed to create PaymentIntent"));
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
