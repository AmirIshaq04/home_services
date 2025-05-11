import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthCubitState extends Equatable {
  final AuthStatus status;
  final String? errorMessage;
  final String? authToken;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profilePicture;
  const AuthCubitState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.agreedToTerms = false,
    this.twoFactorAuth = false,
    this.authToken,
    this.profilePicture,
  });

  AuthCubitState copyWith({
    AuthStatus? status,
    XFile? profilePicture,
    bool? agreedToTerms,
    bool? twoFactorAuth,
    String? errorMessage,
    String? authToken,
  }) {
    return AuthCubitState(
      status: status ?? this.status,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
      twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
      profilePicture: profilePicture ?? this.profilePicture,
      errorMessage: errorMessage ?? this.errorMessage,
      authToken: authToken ?? this.authToken,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMessage,
        authToken,
        profilePicture,
        agreedToTerms,
        twoFactorAuth
      ];
}
