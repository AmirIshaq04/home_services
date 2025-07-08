import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/customer/data/models/create_jobs_model.dart';
import 'package:beatask_flutter/features/customer/domain/repositories/customer_repository.dart';
import 'package:dartz/dartz.dart';

class CreateJobsUsecase {
  final CustomerRepository _customerRepository;
  CreateJobsUsecase(this._customerRepository);

  Future<Either<ResponseModel, Failure>> call(CreateJobsModel model) async {
    return await _customerRepository.createJobs(model);
  }
}
