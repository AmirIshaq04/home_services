class ResponseModel {
  final String message;
  final String? error;
  final int? statusCode;
  final dynamic data;

  ResponseModel({
    required this.message,
    required this.error,
    required this.statusCode,
    this.data,
  });

  factory ResponseModel.fromJson(Map<String, dynamic> json) => ResponseModel(
        message:
            json["message"].toString().replaceAll("[", "").replaceAll("]", ""),
        error: json["error"],
        statusCode: json["statusCode"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "statusCode": statusCode,
        "data": data,
      };
}
