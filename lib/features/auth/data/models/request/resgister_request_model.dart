class ResgisterRequestModel {
  final String email;
  final String password;
  ResgisterRequestModel({required this.email, required this.password});

  toJson() => {
        "email": email,
        "password": password,
      };
}
