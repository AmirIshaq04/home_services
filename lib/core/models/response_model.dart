class ResponseModel {
  final String? message;
  final String? error;
  final int? statusCode;
  final dynamic data;

  ResponseModel({
    this.message,
    this.error,
    this.statusCode,
    this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) {
    try {
      return ResponseModel(
        message: json["message"]?.toString(),
        error: json["error"]?.toString(),
        statusCode: json["statusCode"] ?? 200,
        data: json["data"] ?? {'user': json['user']}, 
      );
    } catch (e) {
      return ResponseModel(
        message: 'Failed to parse response',
        error: e.toString(),
        statusCode: 500,
        data: json,
      );
    }
  }

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "statusCode": statusCode,
        "data": data,
      };

  @override
  String toString() {
    return 'ResponseModel(message: $message, error: $error, statusCode: $statusCode, data: $data)';
  }
}
