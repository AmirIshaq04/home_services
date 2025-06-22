import 'package:beatask_flutter/core/error/exception.dart';
import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/professional/data/datasources/professional_datasource.dart';
import 'package:beatask_flutter/features/professional/data/models/add_services_models.dart';
import 'package:beatask_flutter/features/professional/data/models/home/get_services_model.dart';
import 'package:beatask_flutter/features/professional/domain/repositories/professional_repository.dart';
import 'package:dartz/dartz.dart';

class ProfessionalRepositoriesImpl extends ProfessionalRepository {
  final ProfessionalDatasource _datasource;
  ProfessionalRepositoriesImpl(this._datasource);

//
  @override
  Future<Either<ResponseModel, Failure>> getServices(
      ) async {
    try {
      final response = await _datasource.getServices();
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }

//
  @override
  Future<Either<ResponseModel, Failure>> addService(
      AddServiceModel model) async {
    try {
      final response = await _datasource.addService(model);
      return Left(response);
    } on ServerException catch (e) {
      return right(ServerFailure(e.toString()));
    }
  }
}
