import 'package:equatable/equatable.dart';

abstract class AccountLinkState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AccountLinkInitial extends AccountLinkState {}

class AccountLinkLoading extends AccountLinkState {}

class AccountLinkSuccess extends AccountLinkState {
  final String url;
  AccountLinkSuccess(this.url);

  @override
  List<Object?> get props => [url];
}

class AccountLinkFailure extends AccountLinkState {
  final String message;
  AccountLinkFailure(this.message);

  @override
  List<Object?> get props => [message];
}
