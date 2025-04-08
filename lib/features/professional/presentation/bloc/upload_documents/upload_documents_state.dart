import 'package:equatable/equatable.dart';

class UploadDocumentsState extends Equatable {
  final int? expandedIndex;
  final Map<int, Map<String, String>> documentValues;

  const UploadDocumentsState(
      {this.expandedIndex, this.documentValues = const {}});
  UploadDocumentsState copyWith(
      {int? expandedIndex, Map<int, Map<String, String>>? documentValues}) {
    return UploadDocumentsState(
        expandedIndex: expandedIndex ?? this.expandedIndex,
        documentValues: documentValues ?? this.documentValues);
  }

  @override
  List<Object?> get props => [expandedIndex, documentValues];
}
