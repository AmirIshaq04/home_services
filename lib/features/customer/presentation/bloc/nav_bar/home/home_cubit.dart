import 'package:beatask_flutter/features/customer/presentation/bloc/nav_bar/home/home_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeCubitState> {
  HomeCubit()
      : super(
          HomeCubitState(type: SelectedButton.about,selectedType: null),
        );
  void selectButton(SelectedButton buttonType) {
    emit(
      state.copyWith(type: buttonType),
    );
  }
  void clearSelectedOption() {
  emit(state.copyWith(selectedType: null));
}

void chooseOption(SelectOption option) {
  emit(state.copyWith(selectedType: option));
}

}
