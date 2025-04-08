import 'package:beatask_flutter/features/professional/presentation/bloc/upload_documents/upload_documents_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UploadDocumentsCubit extends Cubit<UploadDocumentsState> {
  UploadDocumentsCubit() : super(UploadDocumentsState());

  void toggleIndex(int index) {
    if (state.expandedIndex == index) {
      return;
    }
    emit(
      state.copyWith(expandedIndex: index),
    );
  }

  void updateField({
    required int docsIndex,
    required String fieldName,
    required String value,
  }) {
    final currentValues =
        Map<int, Map<String, String>>.from(state.documentValues);
    if (currentValues.containsKey(docsIndex)) {
      currentValues[docsIndex] = {};
    }
    currentValues[docsIndex]![fieldName] = value;
    emit(
      state.copyWith(documentValues: currentValues),
    );
  }
}
