

import 'dart:io';

import 'package:beatask_flutter/features/auth/data/models/request/document_upload_request_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/upload_documents_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/upload_documents_bloc/upload_documents_state.dart';
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
   void storeSelectedFile({required UploadDocumentsModel documentType, required File file}) {
  final updatedMap = Map<UploadDocumentsModel, File>.from(state.selectedFiles);
  updatedMap[documentType] = file;

  emit(state.copyWith(selectedFiles: updatedMap));
}
  // Future<void> uploadDocument({
  //   required UploadDocumentsModel documentType,
  //   required File file,
  // }) async {
  //   emit(state.copyWith(progress: 0.1)); // simulate progress (if needed)

  //   final request = DocumentUploadRequestModel(
  //     type: documentType,
  //     file: file,
  //   );

  //   final result = await _uploadUsecase(request);

  //   result.fold(
  //     (success) {
  //       final updatedFiles = Map<String, File>.from(state.uploadedFiles);
  //       updatedFiles[documentType.apiField] = file;
  //       emit(state.copyWith(
  //         uploadedFiles: updatedFiles,
  //         progress: 0.0,
  //       ));
  //     },
  //     (failure) {
  //       emit(state.copyWith(progress: 0.0)); // reset on failure
  //       // Optionally show error via SnackBar or Toast
  //     },
  //   );
  // }
}
