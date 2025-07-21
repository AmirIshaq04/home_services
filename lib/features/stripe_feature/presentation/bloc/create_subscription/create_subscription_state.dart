import 'package:equatable/equatable.dart';

enum SelectedSubscriptionType {basic, introductory, premium }

abstract class CreateSubscriptionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateSubscriptionInitial extends CreateSubscriptionState {}

class CreateSubscriptionLoading extends CreateSubscriptionState {}

class CreateSubscriptionSuccess extends CreateSubscriptionState {
  final SelectedSubscriptionType selected;
  final String userId;
  final String plan;
  final String paymentMethodId;
  CreateSubscriptionSuccess(
      this.paymentMethodId, this.plan, this.userId, this.selected);
  CreateSubscriptionSuccess copyWith({
    SelectedSubscriptionType? selected,
    String? userId,
    String? plan,
    String? paymentMethodId,
  }) {
    return CreateSubscriptionSuccess(
      paymentMethodId ?? this.paymentMethodId,
      plan ?? this.plan,
      userId ?? this.userId,
      selected ?? this.selected,
    );
  }

  @override
  List<Object?> get props => [userId, plan, paymentMethodId,selected];
}

class CreateSubscriptionFailure extends CreateSubscriptionState {
  final String message;
  CreateSubscriptionFailure(this.message);

  @override
  List<Object?> get props => [message];
}
