import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/add_ratings_reviews_service_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class AddRatingsReviewsServiceUsecase {
  final CustomerRepository _customerRepository;
  AddRatingsReviewsServiceUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call(
      AddRatingsReviewsServiceModel model) async {
    return await _customerRepository.addServicesRatingsReviews(model);
  }
}
