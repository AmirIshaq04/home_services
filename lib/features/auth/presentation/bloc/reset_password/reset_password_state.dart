import 'package:equatable/equatable.dart';

abstract class ResetPasswordState extends Equatable {
  const ResetPasswordState();
  @override
  List<Object?> get props => [];
}

class ResetPasswordInital extends ResetPasswordState {}

class ResetPasswordLoading extends ResetPasswordState {}

class ResetPasswordSuccess extends ResetPasswordState {
  final String password;

  const ResetPasswordSuccess({
    required this.password,
  });

  ResetPasswordSuccess copyWith({String? password, String? error}) {
    return ResetPasswordSuccess(
      password: password ?? this.password,
    );
  }

  @override
  List<Object?> get props => [
        password,
      ];
}

class ResetPasswordFailure extends ResetPasswordState {
  final String error;

  const ResetPasswordFailure({required this.error});
  @override
  List<Object?> get props => [
        error,
      ];
}
