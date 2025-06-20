import 'package:equatable/equatable.dart';

abstract class DeactivateAccountState extends Equatable {
  @override
  List<Object?> get props => throw [];
}

class DeactivateAccountInitial extends DeactivateAccountState {}

class DeactivateAccountLoading extends DeactivateAccountState {}

class DeactivateAccountSuccess extends DeactivateAccountState {
    final String message;
  DeactivateAccountSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class DeactivateAccountFailure extends DeactivateAccountState {
  final String error;
  DeactivateAccountFailure(this.error);

  @override
  List<Object?> get props => [error];
}
