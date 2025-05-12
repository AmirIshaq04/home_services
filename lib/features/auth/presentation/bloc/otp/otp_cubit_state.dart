import 'package:equatable/equatable.dart';

class OtpCubitState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadingState extends OtpCubitState {}

class VerifyOtpState extends OtpCubitState {}

class WrongOtpState extends OtpCubitState {
  final String message;
  WrongOtpState({required this.message});
}
