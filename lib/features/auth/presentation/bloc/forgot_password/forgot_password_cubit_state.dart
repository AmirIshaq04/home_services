import 'package:equatable/equatable.dart';

abstract class ForgotPasswordCubitState extends Equatable {
  const ForgotPasswordCubitState();
  @override
  List<Object?> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordCubitState {}

class ForgotPasswordLoading extends ForgotPasswordCubitState {}

class ForgotPasswordSuccess extends ForgotPasswordCubitState {
  final String email;
  const ForgotPasswordSuccess({required this.email});

  ForgotPasswordCubitState copyWith({String? email}) {
    return ForgotPasswordSuccess(email: email ?? this.email);
  }

  @override
  List<Object?> get props => [email];
}

class ForgotPasswordFailure extends ForgotPasswordCubitState {
  final String error;
  const ForgotPasswordFailure({required this.error});

  ForgotPasswordFailure copyWith({String? error}) {
    return ForgotPasswordFailure(error: error ?? this.error);
  }

  @override
  List<Object?> get props => [error];
}
