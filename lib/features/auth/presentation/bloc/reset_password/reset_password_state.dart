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
  final bool isFormValid;
  final String confirmPassword;
  final bool showSuccessMessage;

  const ResetPasswordSuccess({
    this.showSuccessMessage = false,
    required this.password,
    required this.confirmPassword,
    this.isFormValid = false,
  });

  ResetPasswordSuccess copyWith({
    bool? showSuccessMessage,
    String? password,
    bool? isFormValid,
    String? confirmPassword,
  }) {
    return ResetPasswordSuccess(
      showSuccessMessage: showSuccessMessage ?? this.showSuccessMessage,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }

  @override
  List<Object?> get props => [
        password,
        confirmPassword,
        isFormValid,
        showSuccessMessage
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
