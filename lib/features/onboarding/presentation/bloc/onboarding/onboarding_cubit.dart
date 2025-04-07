import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_cubit_state.dart';

class OnboardingCubit extends Cubit<OnboardingCubitState> {
  ///call all use cases here and then initialize them in constructor
  OnboardingCubit() : super(InitialState()) {}
}