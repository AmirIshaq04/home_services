import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/nav_bar_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavBarCubit extends Cubit<NavBarCubitState> {
  NavBarCubit() : super(NavBarCubitState(selectedIndex: 0));

  void selectIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
