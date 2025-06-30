import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class GetRatingsServiceUsecase {
  final CustomerRepository _customerRepository;

  GetRatingsServiceUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call(String serviceId) async {
    return await _customerRepository.getReviewsService(serviceId);
  }
}
