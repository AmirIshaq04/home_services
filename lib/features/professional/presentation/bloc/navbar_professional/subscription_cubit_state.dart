import 'package:equatable/equatable.dart';

enum SelectedSubscriptionType { introductory, premium }

class SubscriptionCubitState extends Equatable {
  final SelectedSubscriptionType? selected;
  const SubscriptionCubitState({this.selected});

  SubscriptionCubitState copyWith({final SelectedSubscriptionType? selected}) {
    return SubscriptionCubitState(selected: selected ?? this.selected);
  }

  @override
  List<Object?> get props => [selected];
}
