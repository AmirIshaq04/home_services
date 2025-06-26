import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_review_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class AddReviewServiceUsecase {
  final CustomerRepository _customerRepository;
  AddReviewServiceUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call(
      AddReviewServiceModel model) async {
    return await _customerRepository.addServiceReview(model);
  }
}
