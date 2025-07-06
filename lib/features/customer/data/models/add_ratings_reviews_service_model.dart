class AddRatingsReviewsServiceModel {
  final String userId;
  final String serviceId;
  final String providerId;
  final double rating;
  final String comment;
  final String photo;
  final List<String> highlights;

  AddRatingsReviewsServiceModel({
    required this.userId,
    required this.serviceId,
    required this.providerId,
    required this.rating,
    required this.comment,
    required this.photo,
    required this.highlights,
  });

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "serviceId": serviceId,
        "providerId": providerId, 
        "rating": rating,
        "comment": comment,
        "photo": photo, 
        "highlights": highlights,
      };
}
