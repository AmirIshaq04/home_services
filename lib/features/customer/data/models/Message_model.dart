class MessageModel {
  final String sender;
  final String receiver;
  final String text;
  final DateTime? timestamp;
  final String? id; // MongoDB _id field, optional if needed

  MessageModel({
    required this.sender,
    required this.receiver,
    required this.text,
    this.timestamp,
    this.id,
  });

  // Factory method to create from JSON (e.g., from API/socket)
  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['_id'], // only if you're using MongoDB ID in frontend
      sender: json['sender'],
      receiver: json['receiver'],
      text: json['text'],
      timestamp:
          json['timestamp'] != null ? DateTime.parse(json['timestamp']) : null,
    );
  }

  // Convert to JSON (e.g., to send via socket)
  Map<String, dynamic> toJson() {
    return {
      'sender': sender,
      'receiver': receiver,
      'text': text,
      'timestamp': timestamp?.toIso8601String(),
    };
  }
}
