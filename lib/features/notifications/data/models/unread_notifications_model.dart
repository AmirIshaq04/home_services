// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

UnreadNotificationsModel unreadNotificationsFromJson(String str) =>
    UnreadNotificationsModel.fromJson(json.decode(str));

String unreadNotificationsToJson(UnreadNotificationsModel data) =>
    json.encode(data.toJson());

class UnreadNotificationsModel {
  bool success;
  int unreadCount;

  UnreadNotificationsModel({
    required this.success,
    required this.unreadCount,
  });

  factory UnreadNotificationsModel.fromJson(Map<String, dynamic> json) =>
      UnreadNotificationsModel(
        success: json["success"],
        unreadCount: json["unreadCount"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "unreadCount": unreadCount,
      };
}
