import 'dart:io';

import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/upload_documents_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_state.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class UploadDocumentsCubit extends Cubit<UploadDocumentsState> {
  final UploadDocumentUsecase _uploadUsecase;

  UploadDocumentsCubit(this._uploadUsecase)
      : super(const UploadDocumentsState());

  void toggleIndex(int index) {
    if (state.progress > 0) return;

    emit(state.copyWith(
      expandedIndex: state.expandedIndex == index ? null : index,
    ));
  }

  void storeSelectedFile(
      {required UploadDocumentsModel documentType, required File file}) {
    final updatedMap =
        Map<UploadDocumentsModel, File>.from(state.selectedFiles);
    updatedMap[documentType] = file;

    emit(state.copyWith(selectedFiles: updatedMap));
  }

  Future<void> uploadAllDocuments() async {
  if (state.selectedFiles.isEmpty) return;

  final progress = ProgressHUD.of(navigationService.context);
  progress?.show();
  emit(state.copyWith(progress: 0.1));

  final formDataMap = <String, dynamic>{};
  for (var entry in state.selectedFiles.entries) {
    final docType = entry.key.apiField;
    final file = entry.value;

    formDataMap[docType] = await MultipartFile.fromFile(
      file.path,
      filename: file.path.split('/').last,
    );
  }

  final formData = FormData.fromMap(formDataMap);

  final result = await _uploadUsecase.uploadMultipleDocuments(formData);

  result.fold((response) {
    toast(response.message.toString());
   emit(state.copyWith(
  progress: 1.0,
  uploadedFiles: {
    for (var entry in state.selectedFiles.entries)
      entry.key.apiField: entry.value
  },
));
  }, (err) {
    toast(err.message);
    emit(state.copyWith(progress: 1.0));
  });

  progress?.dismiss();
}

}
