import 'package:equatable/equatable.dart';

abstract class OtpState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OtpStateInitial extends OtpState {}

class OtpStateLoading extends OtpState {}

class OtpStateSuccess extends OtpState {
  final bool isOtpValid;
  final bool isLoading;
  final String? errorMessage;

  OtpStateSuccess({
    this.isOtpValid = false,
    this.isLoading = false,
    this.errorMessage,
  });

  OtpStateSuccess copyWith({
    bool? isOtpValid,
    bool? isLoading,
    String? errorMessage,
  }) {
    return OtpStateSuccess(
      isOtpValid: isOtpValid ?? this.isOtpValid,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [isOtpValid, isLoading, errorMessage];
}

class OtpStateFailure extends OtpState {
  final String error;

  OtpStateFailure({required this.error});
  @override
  List<Object?> get props => [error];
}
