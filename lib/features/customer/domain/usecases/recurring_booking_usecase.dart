import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/recurring/recurring_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class RecurringBookingUsecase {
  final CustomerRepository _customerRepository;
  RecurringBookingUsecase(this._customerRepository);
  Future<Either<ResponseModel, Failure>> call(
      RecurringBookingModel model) async {
    return await _customerRepository.createRecurringBooking(model);
  }
}
