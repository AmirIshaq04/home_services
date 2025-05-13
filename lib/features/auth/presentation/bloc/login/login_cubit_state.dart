import 'package:equatable/equatable.dart';

class LoginCubitState extends Equatable {
  final bool rememberMe;

  const LoginCubitState({this.rememberMe = false});

  LoginCubitState copyWith({bool? isRemembered}) {
    return LoginCubitState(rememberMe: isRemembered ?? rememberMe);
  }

  @override
  List<Object?> get props => [rememberMe];
}
