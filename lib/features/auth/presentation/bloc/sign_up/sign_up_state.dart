import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:equatable/equatable.dart';

abstract class SignUpState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUpStateInitial extends SignUpState {}

class SignUpStateLoading extends SignUpState {}

class SignUpStateSuccess extends SignUpState {
  final String email;
  final String password;
  final SelectedAccountType accountType;

  SignUpStateSuccess(
      {required this.email, required this.password, required this.accountType});

  SignUpStateSuccess copyWith(
      {String? email, String? password, SelectedAccountType? accountType}) {
    return SignUpStateSuccess(
        email: email ?? this.email,
        password: password ?? this.password,
        accountType: accountType ?? this.accountType);
  }

  @override
  List<Object?> get props => [email, password, accountType];
}

class SignUpStateFailure extends SignUpState {
  final String error;

  SignUpStateFailure({required this.error});
  @override
  List<Object?> get props => [error];
}
