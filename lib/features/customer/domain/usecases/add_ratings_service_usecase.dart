import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class AddRatingsServiceUse {
  final CustomerRepository _customerRepository;
  AddRatingsServiceUse(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call(
      AddRatingsServiceModel model) async {
    return await _customerRepository.addServicesRatings(model);
  }
}
