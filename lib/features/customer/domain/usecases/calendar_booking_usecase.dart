import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/calendar_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class CalendarBookingUsecase {
  final CustomerRepository _customerRepository;
  CalendarBookingUsecase(this._customerRepository);
  Future<Either<ResponseModel, Failure>> call(
      CalendarBookingModel model) async {
    return await _customerRepository.createCalendarBooking(model);
  }
}
