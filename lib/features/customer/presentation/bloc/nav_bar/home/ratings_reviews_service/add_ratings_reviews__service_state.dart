import 'package:equatable/equatable.dart';

abstract class AddRatingsReviewsServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddRatingsReviewsServiceInitial extends AddRatingsReviewsServiceState {}

class AddRatingsReviewsServiceLoading extends AddRatingsReviewsServiceState {}

class AddRatingsReviewsServiceSuccess extends AddRatingsReviewsServiceState {
  final String userId;
  final String serviceId;
  final double ratings;

  AddRatingsReviewsServiceSuccess({
    required this.userId,
    required this.serviceId,
    required this.ratings,
  });

  AddRatingsReviewsServiceSuccess copyWith({
    String? userId,
    String? serviceId,
    double? ratings,
    String? ratingId,
    DateTime? createdAt,
  }) {
    return AddRatingsReviewsServiceSuccess(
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

class AddRatingsReviewsServiceFailure extends AddRatingsReviewsServiceState {
  final String error;

  AddRatingsReviewsServiceFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
