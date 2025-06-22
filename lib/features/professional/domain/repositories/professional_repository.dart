import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/professional/data/models/add_services_models.dart';
import 'package:dartz/dartz.dart';

///write all local/remote api function signatures here
abstract class ProfessionalRepository {
  Future<Either<ResponseModel, Failure>> addService(AddServiceModel model);
  Future<Either<ResponseModel, Failure>> getServices();
}
