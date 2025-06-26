import 'package:equatable/equatable.dart';

abstract class AddReviewServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddReviewServiceInitial extends AddReviewServiceState {}

class AddReviewServicLoading extends AddReviewServiceState {}

class AddReviewServiceSuccess extends AddReviewServiceState {
  final String userId;
  final String serviceId;
  final String review;

  AddReviewServiceSuccess({
    required this.userId,
    required this.serviceId,
    required this.review,
   
  });

  AddReviewServiceSuccess copyWith({
    String? userId,
    String? serviceId,
    String? review,
    String? reviewId,
    DateTime? createdAt,
  }) {
    return AddReviewServiceSuccess(
      userId: userId ?? this.userId,
      serviceId: serviceId ?? this.serviceId,
      review: review ?? this.review,
   
    );
  }

  @override
  List<Object?> get props => [userId, serviceId, review,];
}

class AddReviewServicFailure extends AddReviewServiceState {
  final String error;

  AddReviewServicFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
