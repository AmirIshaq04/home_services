class AddReviewServiceModel {
  final String userId;
  final String serviceId;
  final String review;

  AddReviewServiceModel(
      {required this.userId, required this.serviceId, required this.review});

  toJson() => {
        "userId": userId,
        "serviceId": serviceId,
        "review": review,
      };
}
