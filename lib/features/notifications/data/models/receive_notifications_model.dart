import 'dart:convert';

ReceiveNotificationsModel receiveNotificationsFromJson(String str) =>
    ReceiveNotificationsModel.fromJson(json.decode(str));
String receiveNotificationsToJson(ReceiveNotificationsModel data) =>
    json.encode(data.toJson());

class ReceiveNotificationsModel {
  bool success;
  List<Data> data;

  ReceiveNotificationsModel({
    required this.success,
    required this.data,
  });

  factory ReceiveNotificationsModel.fromJson(Map<String, dynamic> json) =>
      ReceiveNotificationsModel(
        success: json["success"],
        data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Data {
  Metadata metadata;
  String id;
  String toUserId;
  String title;
  String type;
  bool isRead;
  DateTime timestamp;
  int v;

  Data({
    required this.metadata,
    required this.id,
    required this.toUserId,
    required this.title,
    required this.type,
    required this.isRead,
    required this.timestamp,
    required this.v,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        metadata: Metadata.fromJson(json["metadata"]),
        id: json["_id"],
        toUserId: json["toUserId"],
        title: json["title"],
        type: json["type"],
        isRead: json["isRead"],
        timestamp: DateTime.parse(json["timestamp"]),
        v: json["__v"],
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
  String jobId;
  DateTime scheduledTime;

  Metadata({
    required this.jobId,
    required this.scheduledTime,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        jobId: json["jobId"],
        scheduledTime: DateTime.parse(json["scheduledTime"]),
      );

  Map<String, dynamic> toJson() => {
        "jobId": jobId,
        "scheduledTime": scheduledTime.toIso8601String(),
      };
}
