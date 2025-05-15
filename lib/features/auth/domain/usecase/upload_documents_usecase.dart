import 'package:beatask_flutter/core/error/failure.dart';
import 'package:beatask_flutter/core/models/response_model.dart';
import 'package:beatask_flutter/features/auth/data/models/request/document_upload_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';

class UploadDocumentUsecase {
  final AuthRepository _repository;

  UploadDocumentUsecase(this._repository);

  Future<Either<ResponseModel, Failure>> call(
    DocumentUploadRequestModel request,
  ) async {
    return await _repository.uploadDocument(request);
  }
}
