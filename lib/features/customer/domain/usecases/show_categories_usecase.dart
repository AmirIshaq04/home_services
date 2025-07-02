import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class ShowCategoriesUsecase {
  final CustomerRepository _customerRepository;

  ShowCategoriesUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call() async {
    return await _customerRepository.showCategories();
  }
}
