import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/subscription_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionCubit extends Cubit<SubscriptionCubitState> {
  SubscriptionCubit() : super(SubscriptionCubitState());

  void selectedType(SelectedSubscriptionType? type) {
    emit(
      state.copyWith(selected: type),
    );
  }
}
