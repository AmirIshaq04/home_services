import 'package:equatable/equatable.dart';

class ForgotPasswordCubitState extends Equatable {
  final String email;
  const ForgotPasswordCubitState({required this.email});

  ForgotPasswordCubitState copyWith({String? email}) {
    return ForgotPasswordCubitState(email: email ?? this.email);
  }

  @override
  List<Object?> get props => [email];
}
