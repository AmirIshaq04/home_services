import 'package:flutter_bloc/flutter_bloc.dart';
import 'customer_cubit_state.dart';

class CustomerCubit extends Cubit<CustomerCubitState> {
  ///call all use cases here and then initialize them in constructor
  CustomerCubit() : super(InitialState()) {}
}