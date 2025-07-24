import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

class CreateProfileRequestModel {
  final String userId;
  final String firstName;
  final String lastName;
  final String phone;
  final String homeAddress;
  final String description;
  final bool agreedToTerms;
  final bool twoFactorAuth;
  final XFile? profileImage;

  CreateProfileRequestModel({
    required this.userId,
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
    return FormData.fromMap({
      "userId": userId,
      "firstName": firstName,
      "lastName": lastName,
      "phone": phone,
      "homeAddress": homeAddress,
      "description": description,
      "agreedToTerms": agreedToTerms.toString(),
      "twoFactorAuth": twoFactorAuth.toString(),
      if (profileImage != null)
        "profileImage": await MultipartFile.fromFile(
          profileImage!.path,
          filename: profileImage!.name,
        ),
    });
  }
}
