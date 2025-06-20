class DeactivateAccountRequestModel {
  final String email;
  final String? password;
  DeactivateAccountRequestModel({required this.email, this.password});

  toJson() => {
        "email": email,
        "password": password,
      };
}
