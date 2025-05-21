class ResetPasswordRequestModel {
  final String password;

  ResetPasswordRequestModel({
    required this.password,
  });

  toJson() => {
        "password": password,
      };
}
