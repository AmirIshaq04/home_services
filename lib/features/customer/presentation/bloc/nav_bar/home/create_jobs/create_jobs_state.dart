import 'package:equatable/equatable.dart';

abstract class CreateJobsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateJobsInitial extends CreateJobsState {}

class CreateJobsLoading extends CreateJobsState {}

class CreateJobsSuccess extends CreateJobsState {
  final String categoryId;
  final String description;

  CreateJobsSuccess({
    required this.categoryId,
    required this.description,
  });

  CreateJobsSuccess copyWith({
    String? categoryId,
    String? description,
  }) {
    return CreateJobsSuccess(
      categoryId: categoryId ?? this.categoryId,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => [
        categoryId,
        description,
      ];
}

class CreateJobsFailure extends CreateJobsState {
  final String error;

  CreateJobsFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
