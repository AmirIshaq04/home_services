import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/instant_booking_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class InstantBookingUsecase {
  final CustomerRepository _customerRepository;
  InstantBookingUsecase(this._customerRepository);
  Future<Either<ResponseModel, Failure>> call(InstantBookingModel model) async {
    return await _customerRepository.createInstantBooking(model);
  }
}
