import 'package:equatable/equatable.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthCubitState extends Equatable {
  final AuthStatus status;
  final String? errorMessage;
  final String? authToken;

  const AuthCubitState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.authToken,
  });

  AuthCubitState copyWith({
    AuthStatus? status,
    String? errorMessage,
    String? authToken,
  }) {
    return AuthCubitState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      authToken: authToken ?? this.authToken,
    );
  }

  @override
  List<Object?> get props => [status, errorMessage, authToken];
}