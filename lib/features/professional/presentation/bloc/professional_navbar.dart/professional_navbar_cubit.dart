import 'package:beatask_flutter/features/professional/presentation/bloc/professional_navbar.dart/professional_navbar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfessionalNavbarCubit extends Cubit<ProfessionalNavbarState> {
  ProfessionalNavbarCubit() : super(ProfessionalNavbarState(selectedIndex: 0));

  void selectIndex(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
}
