import 'dart:io';

import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:equatable/equatable.dart';

class UploadDocumentsState extends Equatable {
  final int? expandedIndex;
  final Map<UploadDocumentsModel, File> selectedFiles;
  final Map<String, File> uploadedFiles;
  final double progress;
  final bool isSuccess;

  const UploadDocumentsState({
    this.expandedIndex,
    this.isSuccess = false,
    this.uploadedFiles = const {},
    this.selectedFiles = const {},
    this.progress = 0.0,
  });

  UploadDocumentsState copyWith({
    int? expandedIndex,
    bool? isSuccess,
    Map<UploadDocumentsModel, File>? selectedFiles,
    Map<String, File>? uploadedFiles,
    double? progress,
  }) {
    return UploadDocumentsState(
      expandedIndex: expandedIndex ?? this.expandedIndex,
      isSuccess: isSuccess ?? this.isSuccess,
      uploadedFiles: uploadedFiles ?? this.uploadedFiles,
      selectedFiles: selectedFiles ?? this.selectedFiles,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props =>
      [expandedIndex, uploadedFiles, progress, selectedFiles, isSuccess];
}
