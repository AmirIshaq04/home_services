class GoogleAuthRequestModel {
  final String? redirectUrl;
  final String? authToken;

  GoogleAuthRequestModel({this.redirectUrl, this.authToken});

  factory GoogleAuthRequestModel.fromJson(Map<String, dynamic> json) {
    return GoogleAuthRequestModel(
      redirectUrl: json['redirectUrl'],
      authToken: json['authToken'],
    );
  }
}
