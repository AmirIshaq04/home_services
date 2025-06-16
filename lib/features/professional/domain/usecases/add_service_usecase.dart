import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/professional/data/models/add_services_models.dart';
import 'package:beatask_flutter/features/professional/domain/repositories/professional_repository.dart';
import 'package:dartz/dartz.dart';

class AddServiceUsecase {
  final ProfessionalRepository _professionalRepository;

  AddServiceUsecase(this._professionalRepository);

  Future<Either<ResponseModel, Failure>> call(AddServiceModel model) async {
    return await _professionalRepository.addService(model);
  }
}
