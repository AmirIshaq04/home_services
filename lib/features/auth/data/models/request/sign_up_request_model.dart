class SignUpRequestModel {
  final String email;
  final String password;
  final String accountType;

  SignUpRequestModel(
      {required this.email, required this.password, required this.accountType});

  toJson() => {
        "email": email,
        "password": password,
        "accountType": accountType,
      };
}
