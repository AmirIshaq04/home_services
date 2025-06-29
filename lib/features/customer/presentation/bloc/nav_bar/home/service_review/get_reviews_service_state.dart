import 'package:beatask_flutter/features/customer/data/models/get_reviews_service_model.dart';
import 'package:equatable/equatable.dart';

abstract class GetReviewsServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetReviewServiceInitial extends GetReviewsServiceState {}

class GetReviewServicLoading extends GetReviewsServiceState {}

class GetReviewServiceSuccess extends GetReviewsServiceState {
  final String serviceId;
    final List<GetReviewsServiceModel> reviews;

  GetReviewServiceSuccess({
  required this.reviews,
    required this.serviceId,
  });

  GetReviewServiceSuccess copyWith({
    String? serviceId,
    List<GetReviewsServiceModel>?reviews,
  }) {
    return GetReviewServiceSuccess(
      reviews: reviews??this.reviews,
      serviceId: serviceId ?? this.serviceId,
    );
  }

  @override
  List<Object?> get props => [
        serviceId,
        reviews,
      ];
}

class GetReviewServicFailure extends GetReviewsServiceState {
  final String error;

  GetReviewServicFailure({required this.error});

  @override
  List<Object?> get props => [error];
}
