import 'dart:convert';

ReceiveNotificationsModel receiveNotificationsFromJson(String str) =>
    ReceiveNotificationsModel.fromJson(json.decode(str));

String receiveNotificationsToJson(ReceiveNotificationsModel data) =>
    json.encode(data.toJson());

class ReceiveNotificationsModel {
  final bool success;
  final List<NotificationData> data;

  ReceiveNotificationsModel({
    required this.success,
    required this.data,
  });

  factory ReceiveNotificationsModel.fromJson(Map<String, dynamic> json) =>
      ReceiveNotificationsModel(
        success: json["success"] ?? false,
        data: List<NotificationData>.from(
          json["data"].map((x) => NotificationData.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class NotificationData {
  final Metadata metadata;
  final String id;
  final String toUserId;
  final String title;
  final String type;
  final bool isRead;
  final DateTime timestamp;
  final int v;

  NotificationData({
    required this.metadata,
    required this.id,
    required this.toUserId,
    required this.title,
    required this.type,
    required this.isRead,
    required this.timestamp,
    required this.v,
  });

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      NotificationData(
        metadata: Metadata.fromJson(json["metadata"]),
        id: json["_id"] ?? "",
        toUserId: json["toUserId"] ?? "",
        title: json["title"] ?? "",
        type: json["type"] ?? "",
        isRead: json["isRead"] ?? false,
        timestamp: DateTime.parse(json["timestamp"]),
        v: json["__v"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "metadata": metadata.toJson(),
        "_id": id,
        "toUserId": toUserId,
        "title": title,
        "type": type,
        "isRead": isRead,
        "timestamp": timestamp.toIso8601String(),
        "__v": v,
      };
}

class Metadata {
  final String jobId;
  final DateTime scheduledTime;

  Metadata({
    required this.jobId,
    required this.scheduledTime,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        jobId: json["jobId"] ?? "",
        scheduledTime: DateTime.parse(json["scheduledTime"]),
      );

  Map<String, dynamic> toJson() => {
        "jobId": jobId,
        "scheduledTime": scheduledTime.toIso8601String(),
      };
}
