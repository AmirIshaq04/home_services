import 'package:equatable/equatable.dart';

class GoogleLoginState extends Equatable {
  final String idToken;

  const GoogleLoginState({required this.idToken});
  GoogleLoginState copyWith({String? idToken}) {
    return GoogleLoginState(idToken: idToken ?? this.idToken);
  }

  @override
  List<Object?> get props => [idToken];
}
