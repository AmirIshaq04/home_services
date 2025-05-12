import 'package:equatable/equatable.dart';

class OtpCubitState extends Equatable {
  final bool isOtpValid;
  final bool isLoading;
  final String? errorMessage;

  const OtpCubitState({
    this.isOtpValid = false,
    this.isLoading = false,
    this.errorMessage,
  });

  OtpCubitState copyWith({
    bool? isOtpValid,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OtpCubitState(
      isOtpValid: isOtpValid ?? this.isOtpValid,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [isOtpValid, isLoading, errorMessage];
}