import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginStateInitial extends LoginState {}

class LoginStateLoading extends LoginState {}

class LoginStateSuccess extends LoginState {
  final bool rememberMe;
  final String email;
  final String password;

  LoginStateSuccess({
    this.rememberMe = false,
    this.email = '',
    this.password = '',
  });

  LoginStateSuccess copyWith({
    bool? isRemembered,
    String? email,
    String? password,
  }) {
    return LoginStateSuccess(
      rememberMe: isRemembered ?? rememberMe,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  List<Object?> get props => [rememberMe, email, password];

  bool get isFormValid => email.isNotEmpty && password.isNotEmpty;
}

class LoginStateFailure extends LoginState {
  final String error;

  LoginStateFailure({required this.error});
  @override
  List<Object?> get props => [error];
}
