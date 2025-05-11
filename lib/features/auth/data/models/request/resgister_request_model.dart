import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';

class ResgisterRequestModel {
  final String firstName;
  final String lastName;
  final String phone;
  final String homeAddress;
  final String description;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profileImage;
  final SelectedAccountType accountType;
  final String email;
  final String password;

  ResgisterRequestModel({
    required this.email,
    required this.password,
    required this.accountType,
    required this.agreedToTerms,
    required this.description,
    required this.firstName,
    required this.homeAddress,
    required this.phone,
    required this.profileImage,
    required this.lastName,
    required this.twoFactorAuth,
  });

  Future<FormData> toFormData() async {
    String accountTypeString;
    switch (accountType) {
      case SelectedAccountType.customer:
        accountTypeString = 'customer';
        break;
      case SelectedAccountType.professional:
        accountTypeString = 'professional';
        break;
    }

    return FormData.fromMap({
      "firstName": firstName,
      "lastName": lastName,
      "phone": phone,
      "homeAddress": homeAddress,
      "description": description,
      "agreedToTerms": agreedToTerms.toString(),
      "twoFactorAuth": twoFactorAuth.toString(),
      "email": email,
      "password": password,
      "accountType": accountTypeString,
      if (profileImage != null)
        "profileImage": await MultipartFile.fromFile(
          profileImage!.path,
          filename: profileImage!.name,
        ),
    });
  }
}
