import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';

class SignUpRequestModel {
  final String email;
  final String password;
  final SelectedAccountType accountType;

  SignUpRequestModel(
      {required this.email, required this.password, required this.accountType});

  toJson() => {
        "email": email,
        "password": password,
        "accountType": accountType.name,
      };
}
