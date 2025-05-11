import 'package:equatable/equatable.dart';

enum SelectedAccountType { customer, professional }

class AccountTypeState extends Equatable {
  final SelectedAccountType selected;
  const AccountTypeState({required this.selected});

  AccountTypeState copyWith({final SelectedAccountType? selected}) {
    return AccountTypeState(selected: selected ?? this.selected);
  }

  @override
  List<Object?> get props => [selected];
}
