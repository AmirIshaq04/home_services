import 'package:equatable/equatable.dart';

class LoginCubitState extends Equatable {
  final bool rememberMe;
  final String email;
  final String password;

  const LoginCubitState({
    this.rememberMe = false,
    this.email = '',
    this.password = '',
  });

  LoginCubitState copyWith({
    bool? isRemembered,
    String? email,
    String? password,
  }) {
    return LoginCubitState(
      rememberMe: isRemembered ?? rememberMe,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  List<Object?> get props => [rememberMe, email, password];

  bool get isFormValid => email.isNotEmpty && password.isNotEmpty;
}
