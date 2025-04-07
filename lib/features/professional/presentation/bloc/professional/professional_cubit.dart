import 'package:flutter_bloc/flutter_bloc.dart';
import 'professional_cubit_state.dart';

class ProfessionalCubit extends Cubit<ProfessionalCubitState> {
  ///call all use cases here and then initialize them in constructor
  ProfessionalCubit() : super(InitialState()) {}
}