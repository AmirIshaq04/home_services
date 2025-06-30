// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

List<GetRatingsServiceModel> welcomeFromJson(String str) =>
    List<GetRatingsServiceModel>.from(
        json.decode(str).map((x) => GetRatingsServiceModel.fromJson(x)));

String welcomeToJson(List<GetRatingsServiceModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetRatingsServiceModel {
  String id;
  String userId;
  String serviceId;
  double rating;
  DateTime createdAt;
  int v;

  GetRatingsServiceModel({
    required this.id,
    required this.userId,
    required this.serviceId,
    required this.rating,
    required this.createdAt,
    required this.v,
  });

  factory GetRatingsServiceModel.fromJson(Map<String, dynamic> json) =>
      GetRatingsServiceModel(
        id: json["_id"],
        userId: json["userId"],
        serviceId: json["serviceId"],
        rating: json["rating"]?.toDouble(),
        createdAt: DateTime.parse(json["createdAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "serviceId": serviceId,
        "rating": rating,
        "createdAt": createdAt.toIso8601String(),
        "__v": v,
      };
}
