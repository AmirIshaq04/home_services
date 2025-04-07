import 'package:beatask_flutter/features/auth/presentation/bloc/auth_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit() : super(AuthCubitState());
}
