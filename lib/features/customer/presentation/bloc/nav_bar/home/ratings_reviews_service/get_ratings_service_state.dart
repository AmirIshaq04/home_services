import 'package:beatask_flutter/features/customer/data/models/get_ratings_service_model.dart';
import 'package:equatable/equatable.dart';

abstract class GetRatingsServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetRatingsServiceInitial extends GetRatingsServiceState {}

class GetRatingsServiceLoading extends GetRatingsServiceState {}

class GetRatingsServiceSuccess extends GetRatingsServiceState {
  final String serviceId;
  final List<GetRatingsServiceModel> ratings;

  GetRatingsServiceSuccess({
    required this.ratings,
    required this.serviceId,
  });

  GetRatingsServiceSuccess copyWith({
    String? serviceId,
    List<GetRatingsServiceModel>? ratings,
  }) {
    return GetRatingsServiceSuccess(
      ratings: ratings ?? this.ratings,
      serviceId: serviceId ?? this.serviceId,
    );
  }

  @override
  List<Object?> get props => [
        serviceId,
        ratings,
      ];
}

class GetRatingsServiceFailure extends GetRatingsServiceState {
  final String error;

  GetRatingsServiceFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
