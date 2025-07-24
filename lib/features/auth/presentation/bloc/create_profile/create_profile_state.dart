import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

enum AuthStatus { initial, loading, success, failure }

class CreateProfileState extends Equatable {
  final AuthStatus status;
  final bool isFormValid;
  final bool showImageError;
  final String? errorMessage;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profilePicture;

  final String? firstName;
  final String? lastName;
  final String? phone;

  final String? address;
  final String? description;

  const CreateProfileState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.isFormValid = false,
    this.showImageError = false,
    this.agreedToTerms = false,
    this.twoFactorAuth = false,
    this.profilePicture,
    this.firstName,
    this.lastName,
    this.phone,
    this.address,
    this.description,
  });

  CreateProfileState copyWith({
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
    return CreateProfileState(
      status: status ?? this.status,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
      isFormValid: isFormValid ?? this.isFormValid,
      twoFactorAuth: twoFactorAuth ?? this.twoFactorAuth,
      showImageError: showImageError ?? this.showImageError,
      profilePicture: profilePicture ?? this.profilePicture,
      errorMessage: errorMessage ?? this.errorMessage,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      description: description ?? this.description,
    );
  }

  @override
  List<Object?> get props => [
        status,
        errorMessage,
        profilePicture,
        agreedToTerms,
        twoFactorAuth,
        showImageError,
        isFormValid,
        firstName,
        lastName,
        phone,
        address,
        description,
      ];
}
