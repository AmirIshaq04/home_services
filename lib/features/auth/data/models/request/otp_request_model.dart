class OtpRequestModel {
  final String email;
  final String? otp;
  OtpRequestModel({required this.email, this.otp});

  toJson() => {
        "email": email,
        "otp": otp,
      };
}
