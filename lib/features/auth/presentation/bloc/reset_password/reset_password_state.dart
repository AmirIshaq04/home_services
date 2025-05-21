import 'package:equatable/equatable.dart';

class ResetPasswordState extends Equatable {
  final String password;
  final String? error;

  const ResetPasswordState({required this.password, this.error});
  ResetPasswordState copyWith({String? password, String? error}) {
    return ResetPasswordState(
        password: password ?? this.password, error: error ?? this.error);
  }

  @override
  List<Object?> get props => [password, error];
}
