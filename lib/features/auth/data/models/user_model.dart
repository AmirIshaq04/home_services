class UserModel {
  String? accessToken, refreshToken;
  User? user;

  UserModel({this.accessToken, this.refreshToken, this.user});

  UserModel.fromJson(Map<String, dynamic> json) {
    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['accessToken'] = accessToken;
    data['refreshToken'] = refreshToken;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class User {
  String? name;
  String? email;
  String? accountType;
  String? loginAs;
  bool? is2FAEnabled;

  User(
      {this.name,
      this.email,
      this.accountType,
      this.loginAs,
      this.is2FAEnabled});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    accountType = json['accountType']?.toString(); // Ensure string conversion
    loginAs = json['loginAs'];
    is2FAEnabled = json['is2FAEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['accountType'] = accountType;
    data['loginAs'] = loginAs;
    data['is2FAEnabled'] = is2FAEnabled;
    return data;
  }
}
