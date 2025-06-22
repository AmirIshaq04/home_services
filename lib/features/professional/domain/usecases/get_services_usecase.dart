import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/professional/domain/repositories/professional_repository.dart';
import 'package:dartz/dartz.dart';

class GetServicesUsecase {
  final ProfessionalRepository _professionalRepository;

  GetServicesUsecase(this._professionalRepository);

  Future<Either<ResponseModel, Failure>> call() async {
    return await _professionalRepository.getServices();
  }
}
