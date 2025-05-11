import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountTypeCubit extends Cubit<AccountTypeState> {
  AccountTypeCubit()
      : super(AccountTypeState(selected: SelectedAccountType.customer));

  void selectedType(SelectedAccountType type) {
    emit(
      state.copyWith(selected: type),
    );
  }
}
