// import 'package:equatable/equatable.dart';
// import 'package:image_picker/image_picker.dart';

// enum AuthStatus { initial, loading, success, failure }

// class AuthCubitState extends Equatable {
//   final AuthStatus status;
//   final bool isFormValid;
//   final bool showImageError;
//   final String? errorMessage;
//   final String? authToken;
//   final bool agreedToTerms;
//   final bool twoFactorAuth;
//   final XFile? profilePicture;
//   const AuthCubitState({
//     this.status = AuthStatus.initial,
//     this.errorMessage,
//     required this.isFormValid,
//     this.showImageError = false,
//     this.agreedToTerms = false,
//     this.twoFactorAuth = false,
//     this.authToken,
//     this.profilePicture,
//   });

//   AuthCubitState copyWith({
//     AuthStatus? status,
//     XFile? profilePicture,
//     bool? isFormValid,
//     bool? agreedToTerms,
//     bool? twoFactorAuth,
//     bool? showImageError,
//     String? errorMessage,
//     String? authToken,
//   }) {
//     return AuthCubitState(
//       status: status ?? this.status,
//       agreedToTerms: agreedToTerms ?? this.agreedToTerms,
//       isFormValid: isFormValid ?? this.isFormValid,
//       twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
//       showImageError: showImageError ?? this.showImageError,
//       profilePicture: profilePicture ?? this.profilePicture,
//       errorMessage: errorMessage ?? this.errorMessage,
//       authToken: authToken ?? this.authToken,
//     );
//   }

//   @override
//   List<Object?> get props => [
//         status,
//         errorMessage,
//         authToken,
//         profilePicture,
//         agreedToTerms,
//         twoFactorAuth,
//         showImageError,
//         isFormValid
//       ];
// }

import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

enum AuthStatus { initial, loading, success, failure }

class AuthCubitState extends Equatable {
  final AuthStatus status;
  final bool isFormValid;
  final bool showImageError;
  final String? errorMessage;
  final String? authToken;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profilePicture;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? password;
  final String? address;
  final String? description;

  const AuthCubitState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.isFormValid = false,
    this.showImageError = false,
    this.agreedToTerms = false,
    this.twoFactorAuth = false,
    this.authToken,
    this.profilePicture,
    this.email,
    this.firstName,
    this.lastName,
    this.phone,
    this.password,
    this.address,
    this.description,
  });

  AuthCubitState copyWith({
    AuthStatus? status,
    XFile? profilePicture,
    bool? isFormValid,
    bool? agreedToTerms,
    bool? twoFactorAuth,
    bool? showImageError,
    String? errorMessage,
    String? authToken,
    String? email,
    String? firstName,
    String? lastName,
    String? phone,
    String? password,
    String? address,
    String? description,
  }) {
    return AuthCubitState(
      status: status ?? this.status,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
      isFormValid: isFormValid ?? this.isFormValid,
      twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
      showImageError: showImageError ?? this.showImageError,
      profilePicture: profilePicture ?? this.profilePicture,
      errorMessage: errorMessage ?? this.errorMessage,
      authToken: authToken ?? this.authToken,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      address: address ?? this.address,
      description: description ?? this.description,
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
        isFormValid,
        email,
        firstName,
        lastName,
        phone,
        password,
        address,
        description,
      ];
}