import 'package:equatable/equatable.dart';

abstract class AddRatingsServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddRatingsServiceInitial extends AddRatingsServiceState {}

class AddRatingsServicLoading extends AddRatingsServiceState {}

class AddRatingsServiceSuccess extends AddRatingsServiceState {
  final String userId;
  final String serviceId;
  final double ratings;

  AddRatingsServiceSuccess({
    required this.userId,
    required this.serviceId,
    required this.ratings,
  });

  AddRatingsServiceSuccess copyWith({
    String? userId,
    String? serviceId,
    double? ratings,
    String? ratingId,
    DateTime? createdAt,
  }) {
    return AddRatingsServiceSuccess(
      userId: userId ?? this.userId,
      serviceId: serviceId ?? this.serviceId,
      ratings: ratings ?? this.ratings,
    );
  }

  @override
  List<Object?> get props => [
        userId,
        serviceId,
        ratings,
      ];
}

class AddRatingsServiceFailure extends AddRatingsServiceState {
  final String error;

  AddRatingsServiceFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
