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
  final String customerId;

  CreateJobsSuccess({
    required this.categoryId,
    required this.description,
    required this.customerId,
  });

  CreateJobsSuccess copyWith({
    String? categoryId,
    String? description,
    String? customerId,
  }) {
    return CreateJobsSuccess(
        categoryId: categoryId ?? this.categoryId,
        description: description ?? this.description,
        customerId: customerId ?? this.customerId);
  }

  @override
  List<Object?> get props => [
        categoryId,
        description,
        customerId
      ];
}

class CreateJobsFailure extends CreateJobsState {
  final String error;

  CreateJobsFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
