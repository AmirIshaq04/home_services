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
  String? type;
  String? loginAs;
  bool? is2FAEnabled;

  User({this.name, this.email, this.type, this.loginAs, this.is2FAEnabled});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    type = json['type'];
    loginAs = json['loginAs'];
    is2FAEnabled = json['is2FAEnabled'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['type'] = type;
    data['loginAs'] = loginAs;
    data['is2FAEnabled'] = is2FAEnabled;
    return data;
  }
}
