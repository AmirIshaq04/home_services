import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthCubitState extends Equatable {
  final AuthStatus status;
  final bool showImageError;
  final String? errorMessage;
  final String? authToken;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profilePicture;
  const AuthCubitState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.showImageError = false,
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
    bool? showImageError,
    String? errorMessage,
    String? authToken,
  }) {
    return AuthCubitState(
      status: status ?? this.status,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
      twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
      showImageError: showImageError ?? this.showImageError,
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
        twoFactorAuth,
        showImageError,
      ];
}
