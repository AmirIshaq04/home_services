import 'package:equatable/equatable.dart';

enum SelectedAccountType { custommer, professional }

class AccountTypeState extends Equatable {
  final SelectedAccountType? selected;
  const AccountTypeState({this.selected});

  AccountTypeState copyWith({final SelectedAccountType? selected}) {
    return AccountTypeState(selected: selected ?? this.selected);
  }

  @override
  List<Object?> get props => [selected];
}
