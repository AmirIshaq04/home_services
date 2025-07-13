import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'card_validation_cubit_state.dart';

class CardValidationCubit extends Cubit<CardValidationCubitState> {
  CardValidationCubit() : super(CardValidationInitial());

  void onCardChanged(CardFieldInputDetails? details) {
    if (details == null || !details.complete) {
      emit(CardInvalid());
    } else {
      emit(CardValid());
    }
  }

  void resetValidation() {
    emit(CardValidationInitial());
  }
}
