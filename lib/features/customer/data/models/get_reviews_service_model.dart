// class GetReviewsServiceModel {
//   final String id;
//   final String userId;
//   final String serviceId;
//   final String? providerId;
//   final int? rating;
//   final String? photo;
//   final List<String> highlights;
//   final DateTime createdAt;
//   final int v;
//   final String? review;
//   final dynamic userProfile;

//   GetReviewsServiceModel({
//     required this.id,
//     required this.userId,
//     required this.serviceId,
//     this.providerId,
//     this.rating,
//     this.photo,
//     this.review,
//     required this.highlights,
//     required this.createdAt,
//     required this.v,
//     this.userProfile,
//   });

//   factory GetReviewsServiceModel.fromJson(Map<String, dynamic> json) =>
//       GetReviewsServiceModel(
//         id: json["_id"],
//         review: json["review"],
//         userId: json["userId"],
//         providerId: json["providerId"], // can be null
//         serviceId: json["serviceId"],
//         rating: json["rating"], // can be null
//         photo: json["photo"], // can be null
//         highlights: json["highlights"] != null
//             ? List<String>.from(json["highlights"].map((x) => x))
//             : [],
//         createdAt: DateTime.parse(json["createdAt"]),
//         v: json["__v"] ?? 0,
//         userProfile: json["userProfile"],
//       );
// }

class GetReviewsServiceModel {
  final String id;
  final String userId;
  final String serviceId;
  final String? providerId;
  final double? rating; // changed from int? to double?
  final String? photo;
  final List<String> highlights;
  final DateTime createdAt;
  final int v;
  final String? review;
  final dynamic userProfile;

  GetReviewsServiceModel({
    required this.id,
    required this.userId,
    required this.serviceId,
    this.providerId,
    this.rating,
    this.photo,
    this.review,
    required this.highlights,
    required this.createdAt,
    required this.v,
    this.userProfile,
  });

  factory GetReviewsServiceModel.fromJson(Map<String, dynamic> json) =>
      GetReviewsServiceModel(
        id: json["_id"],
        review: json["review"],
        userId: json["userId"],
        providerId: json["providerId"],
        serviceId: json["serviceId"],
        rating: json["rating"] != null ? (json["rating"] as num).toDouble() : null,
        photo: json["photo"],
        highlights: json["highlights"] != null
            ? List<String>.from(json["highlights"].map((x) => x))
            : [],
        createdAt: DateTime.parse(json["createdAt"]),
        v: json["__v"] ?? 0,
        userProfile: json["userProfile"],
      );
}
