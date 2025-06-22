import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/models/response_model.dart';

class GetAllServicesUsecase {
  final CustomerRepository _customerRepository;

  GetAllServicesUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call() async {
    return await _customerRepository.getServices();
  }
}
