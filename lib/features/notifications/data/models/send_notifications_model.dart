class SendNotificationsModel {
  final String toUserId;
  final String title;
  final String type;
  final Map<String, dynamic> metadata;

  SendNotificationsModel(
      {required this.toUserId,
      required this.title,
      required this.type,
      required this.metadata});
  toJson() => {
        "toUserId": toUserId,
        "title": title,
        "type": type,
        "metadata": metadata,
      };
}
