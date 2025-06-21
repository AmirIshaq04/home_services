class DeleteAccountRequestModel {
  final String email;
  final String? password;
  DeleteAccountRequestModel({required this.email, this.password});

  toJson() => {
        "email": email,
        "password": password,
      };
}
