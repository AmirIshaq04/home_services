import 'dart:io';

import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:dio/dio.dart';

class DocumentUploadRequestModel {
  final UploadDocumentsModel type;
  final File file;
  const DocumentUploadRequestModel({
    required this.type,
    required this.file,
  });
  Future<FormData> toFormData() async {
    return FormData.fromMap({
      "documentType": type.apiField,
      "file": await MultipartFile.fromFile(
        file.path,
        filename: file.path.split('/').last,
      )
    });
  }
}
