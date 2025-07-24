import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/routes/routes_service.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/core/utils/utils.dart';
import 'package:beatask_flutter/features/auth/data/models/request/create_profile_request_model.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/auth/domain/usecase/create_profile_usecase.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/account_type/account_type_state.dart';
import 'package:beatask_flutter/features/auth/presentation/bloc/create_profile/create_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:image_picker/image_picker.dart';

class CreateProfileCubit extends Cubit<CreateProfileState> {
  final CreateProfileUsecase _usecase;

  CreateProfileCubit(
    this._usecase,
  ) : super(const CreateProfileState());

  void validateFormFields({
    required String firstName,
    required String lastName,
    required String phone,
    required String address,
    required String description,
    required XFile? profileImage,
    required bool agreedToTerms,
    required bool twoFactorAuth,
  }) {
    final isFormValid = firstName.isNotEmpty &&
        lastName.isNotEmpty &&
        phone.isNotEmpty &&
        address.isNotEmpty &&
        description.isNotEmpty &&
        profileImage != null &&
        agreedToTerms &&
        twoFactorAuth;

    emit(state.copyWith(
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      address: address,
      description: description,
      profilePicture: profileImage,
      agreedToTerms: agreedToTerms,
      twoFactorAuth: twoFactorAuth,
      isFormValid: isFormValid,
    ));
  }

  void onAgreedToTerms(bool value) {
    emit(state.copyWith(agreedToTerms: value));
    _validateCurrentState();
  }

  void onTwoFactorAuth(bool value) {
    emit(state.copyWith(twoFactorAuth: value));
    _validateCurrentState();
  }

  final ImagePicker imagePicker = ImagePicker();
  Future<void> pickProfile() async {
    final XFile? selectedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);
    emit(state.copyWith(
      profilePicture: selectedImage,
      showImageError: false,
    ));
    _validateCurrentState();
  }

  void toggleImageError(bool isError) {
    emit(state.copyWith(showImageError: isError));
  }

  void _validateCurrentState() {
    validateFormFields(
      firstName: state.firstName ?? '',
      lastName: state.lastName ?? '',
      phone: state.phone ?? '',
      address: state.address ?? '',
      description: state.description ?? '',
      profileImage: state.profilePicture,
      agreedToTerms: state.agreedToTerms,
      twoFactorAuth: state.twoFactorAuth,
    );
  }

  Future<void> createProfile({
    required String firstName,
    required String lastName,
    required String phone,
    required String description,
    required XFile? profileImage,
    required SelectedAccountType accountType,
    required String homeAddress,
  }) async {
    final progress = ProgressHUD.of(navigationService.context);
    debugPrint(
        '[AUTH_CUBIT] Starting registration - accountType: $accountType');
    try {
      final savedUserString = StorageService.getValue(StorageKeys.user);

      if (savedUserString == null) {
        throw Exception('No user data found in storage');
      }

      final decodedJson = jsonDecode(savedUserString);

      if (decodedJson is! Map<String, dynamic>) {
        throw Exception('Invalid user data in storage');
      }

      final userModel = UserModel.fromJson(decodedJson);

      if (userModel.user == null || userModel.user?.id == null) {
        throw Exception('User info is incomplete in stored user model');
      }

      final userId = userModel.user!.id!;
      final userRole = userModel.user!.accountType;
      final model = CreateProfileRequestModel(
          userId: userId,
          agreedToTerms: state.agreedToTerms,
          description: description,
          firstName: firstName,
          lastName: lastName,
          homeAddress: homeAddress,
          phone: phone,
          profileImage: profileImage,
          twoFactorAuth: state.twoFactorAuth);
      debugPrint(
          '[AUTH_CUBIT] Model created: ${await model.toFormData().then((fd) => fd.fields)}');
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();
      final result = await _usecase.call(model);

      result.fold(
        (response) {
          debugPrint(
              '[AUTH_CUBIT] Registration response: ${response.toString()}');
          progress?.dismiss();

          if (response.statusCode.toString() == '201') {
            toast(response.message.toString());
            if (userRole == 'customer') {
              navigationService.to(name: Routes.ACCOUNTCREATEDSUCCESS);
            } else {
              navigationService.to(name: Routes.PROVIDERSTRIPEVERIFICATION);
            }
            print("Selected account type in cubit is: $accountType");
          } else {
            toast(response.message.toString());
          }
        },
        (error) {
          debugPrint('[AUTH_CUBIT] Registration error: ${error.toString()}');
          progress?.dismiss();
          emit(state.copyWith(
            status: AuthStatus.failure,
            errorMessage: error.message,
          ));
          toast(error.message);
        },
      );
    } catch (e) {
      progress?.dismiss();
      emit(state.copyWith(
        status: AuthStatus.failure,
        errorMessage: 'Unexpected error occurred',
      ));
    }
  }
}
