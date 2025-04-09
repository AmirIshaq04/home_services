// upload_documents_cubit.dart
import 'package:beatask_flutter/features/professional/data/models/upload_documents_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'upload_documents_state.dart';

class UploadDocumentsCubit extends Cubit<UploadDocumentsState> {
  UploadDocumentsCubit() : super(UploadDocumentsState());

  void toggleIndex(int index) {
    if (state.expandedIndex == index) {
      return;
    }
    emit(state.copyWith(expandedIndex: index));
  }

  void initializeControllers(List<DocumentField> fields) {
    final newControllers =
        Map<String, TextEditingController>.from(state.controllers);

    // Only create new controllers if they don't exist
    for (final field in fields) {
      if (!newControllers.containsKey(field.key)) {
        newControllers[field.key] = TextEditingController();
      }
    }

    emit(state.copyWith(controllers: newControllers));
  }

  void disposeControllers() {
    for (final controller in state.controllers.values) {
      controller.dispose();
    }
    emit(state.copyWith(controllers: {}));
  }

  Map<String, String> getFieldValues() {
    final values = <String, String>{};
    for (final entry in state.controllers.entries) {
      values[entry.key] = entry.value.text;
    }
    return values;
  }
}
