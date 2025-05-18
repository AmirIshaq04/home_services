class UserModel {
  String? accessToken;
  String? refreshToken;
  User? user;
  String? get accountType => user?.accountType;

  UserModel({this.accessToken, this.refreshToken, this.user});

  UserModel.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;

    accessToken = json['accessToken'];
    refreshToken = json['refreshToken'];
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
  String? id;
  String? name;
  String? email;
  String? accountType;
  String? loginAs;
  bool? is2FAEnabled;

  User({
    this.id,
    this.name,
    this.email,
    this.accountType,
    this.loginAs,
    this.is2FAEnabled,
  });

  User.fromJson(Map<String, dynamic> json) {
    id = json['id']?.toString();
    name = json['name'];
    email = json['email'];
    accountType = json['accountType']?.toString();
    loginAs = json['loginAs'];
    is2FAEnabled = json['is2FAEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['accountType'] = accountType;
    data['loginAs'] = loginAs;
    data['is2FAEnabled'] = is2FAEnabled;
    return data;
  }
}
