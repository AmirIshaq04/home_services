// upload_documents_state.dart
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class UploadDocumentsState extends Equatable {
  final int? expandedIndex;
  final Map<String, TextEditingController> controllers;

  const UploadDocumentsState({
    this.expandedIndex,
    this.controllers = const {},
  });

  UploadDocumentsState copyWith({
    int? expandedIndex,
    Map<String, TextEditingController>? controllers,
  }) {
    return UploadDocumentsState(
      expandedIndex: expandedIndex ?? this.expandedIndex,
      controllers: controllers ?? this.controllers,
    );
  }

  @override
  List<Object?> get props => [expandedIndex, controllers];
}
