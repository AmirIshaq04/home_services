// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

List<GetReviewsServiceModel> welcomeFromJson(String str) =>
    List<GetReviewsServiceModel>.from(
        json.decode(str).map((x) => GetReviewsServiceModel.fromJson(x)));

String welcomeToJson(List<GetReviewsServiceModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetReviewsServiceModel {
  String id;
  String userId;
  String serviceId;
  String review;
  DateTime createdAt;
  int v;

  GetReviewsServiceModel({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.review,
    required this.createdAt,
    required this.v,
  });

  factory GetReviewsServiceModel.fromJson(Map<String, dynamic> json) =>
      GetReviewsServiceModel(
        id: json["_id"],
        userId: json["userId"],
        serviceId: json["serviceId"],
        review: json["review"],
        createdAt: DateTime.parse(json["createdAt"]).toLocal(),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "serviceId": serviceId,
        "review": review,
        "createdAt": createdAt.toIso8601String(),
        "__v": v,
      };
}
