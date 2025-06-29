class AddRatingsServiceModel {
  final String userId;
  final String serviceId;
  final double ratings;

  AddRatingsServiceModel(
      {required this.userId, required this.serviceId, required this.ratings});

  toJson() => {
        "userId": userId,
        "serviceId": serviceId,
        "rating": ratings,
      };
}
