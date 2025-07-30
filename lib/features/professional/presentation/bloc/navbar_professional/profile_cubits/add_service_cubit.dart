import 'dart:convert';
import 'dart:io';

import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:beatask_flutter/features/professional/data/models/add_services_models.dart';
import 'package:beatask_flutter/features/professional/domain/usecases/add_service_usecase.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';

class AddServiceCubit extends Cubit<AddServiceState> {
  final AddServiceUsecase _usecase;

  AddServiceCubit(
    this._usecase,
  ) : super(AddServiceFormState());
  File? _serviceImage;
  File? _certificate;
  bool get hasImage => _serviceImage != null;
  bool get hasCertificate => _certificate != null;
  final Map<String, List<String>> categorySkillsMap = {
    '68891c085994cb3f0b78e740': [
      'Residential Cleaning Services',
      'Lawn Care and Trimming',
      'Interior Decorating and Design',
      'Home Repair and Handyman Services',
      'Roofing Repair and Maintenance',
      'General Construction Services',
      'Environmental and Air Quality Testing',
      'Appliance Setup and Installation',
      'Appliance Maintenance and Repair',
    ],
    '68891d595994cb3f0b78e742': [
      'Fitness Coaching',
      'Personal Development Coaching',
      'Yoga Sessions',
      'Pilates Sessions',
      'Nutritional Guidance',
      'Family Therapy',
      'Health and Wellness',
      'Marriage and Relationship Therapy',
      'Rehabilitation Therapy',
      'Mental Health Therapy and Counseling',
    ],
    '68891d9d5994cb3f0b78e744': [
      'Dog Walking',
      'Pet Sitting',
      'Grooming',
      'Dog Daycare',
      'Dog Training',
    ],
    '68891e1b5994cb3f0b78e746': [
      'Accounting',
      'Corporate Law Attorney',
      'Business Tax Preparation',
      'Business Consulting',
      'Criminal Defense Attorney',
      'Divorce Attorney',
      'Intellectual Property Attorney',
      'Marketing',
      'Personal Financial Planning',
      'Real Estate Attorney',
    ],
    '68891e7c5994cb3f0b78e748': [
      'Animation',
      'Graphic Design',
      'Logo Design',
      'Presentation Design',
      'Software Development',
      'Social Media Marketing',
      'Web Design',
      'Writing and Editing Services',
    ],
    '6889207043d3c1d594147eae': [
      'DJ',
      'Wedding planner',
      'Wedding and Event Catering',
      'Wedding and Event Makeup',
      'Photo Booth Rental',
      'Bartending',
      'Event Planning',
      'Event Security & Bouncer Services',
      'Music Entertainment',
      'Personal Chef',
      'Wedding Cakes',
      'Wedding Coordination',
      'Wedding Florist',
      'Wedding Planning',
      'Wedding and Event Hair Styling',
      'Wedding and Event Photography',
      'Wedding and Event Venue Rental',
      'Wedding and Event Videography',
    ],
    '688920e443d3c1d594147eb0': [
      'Singing',
      'Piano',
      'Personal Self-Defense Training',
      'Literacy Tutoring',
      'Mathematics Tutoring',
      'Individual Yoga Sessions',
      'Acting Coaching',
      'Guitar Instruction',
      'Science Tutoring',
      'Language Lessons',
      'Test Preparation Services',
    ],
    '688921a343d3c1d594147eb4': [
      'Business Law',
      'Contract Negotiation',
      'Legal Interpretation',
      'Disability Rights',
      'Estate Planning',
      'Immigration',
      'Intellectual Property',
      'Global Law',
      'Workplace Rights',
      'Legal Documentation',
      'Conflict Resolution',
      'Injury Claims',
      'Legal Process',
      'Property Law',
      'Tax Regulation',
      'Traffic Violations',
      'Wills and Trusts',
    ],
    '688921f643d3c1d594147eb6': [
      'Computer Troubleshooting',
      'Data Retrieval',
      'Mobile Device Repair',
      'Fitness Equipment Fix',
      'Repair',
      'Appliance Setup',
      'Network Support',
    ],
    '6889222643d3c1d594147eb8': [
      'CV writing',
      'House and Dog sitter',
      'Private Investigation',
      'Photography',
      'Individual Tax Preparation',
    ],
  };

  void availability(bool value) {
    final current = state;
    if (current is AddServiceFormState) {
      emit(current.copyWith(
        isAvailable: value,
      ));
    } else if (current is AddServiceSuccess) {
      emit(AddServiceAvailabilityUpdated(value));
    }
  }

  void resetForm() {
    emit(AddServiceFormState());
  }

  void selectedCategory(String categoryId) {
    final skills = categorySkillsMap[categoryId] ?? [];
    final current = state;
    bool isAvailable = true;
    if (current is AddServiceFormState) {
      isAvailable = current.isAvailable;
    }
    emit(AddServiceFormState(
      selectedCategory: categoryId,
      skillOptions: skills,
      selectedSkill: [],
      isAvailable: isAvailable,
    ));
  }

  void selectMultipleSkills(List<String> skills) {
    final current = state as AddServiceFormState;
    emit(current.copyWith(selectedSkill: skills));
  }

  void addImage(File image) {
    _serviceImage = image;
    final current = state;
    if (current is AddServiceFormState) {
      emit(current.copyWith(serviceImage: image));
    }
  }

  void addCertificate(File certificate) {
    _certificate = certificate;
    final current = state;
    if (current is AddServiceFormState) {
      emit(current.copyWith(certificate: certificate));
    }
  }

  bool prepareServiceData(
      {required String userId,
      required String serviceName,
      required String pricingType,
      required int experience,
      required double pricing,
      required double discountedPrice,
      required String description,
      required bool isAvailable,
      re}) {
    final current = state;
    if (current is AddServiceFormState) {
      // if (current.selectedCategory == null || current.selectedSkill == null) {
      //   emit(AddserviceFailure(message: "Please select category and skill"));
      //   return false;
      // }
      if (current.selectedCategory == null || current.selectedSkill!.isEmpty) {
        emit(AddserviceFailure(
            message: "Please select category and at least one skill"));
        return false;
      }

      if (_serviceImage == null || _certificate == null) {
        emit(AddserviceFailure(message: "Please add image and certificate"));
        return false;
      }
      return true;
    }

    emit(AddserviceFailure(message: "Invalid form state"));
    return false;
  }

  //
  Future<void> addNewService({
    required String serviceName,
    required String pricingType,
    required int experience,
    required double pricing,
    required double discountedPrice,
    required String description,
    required bool isAvailable,
    required String categoryId,
  }) async {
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
    final progress = ProgressHUD.of(navigationService.context);
    if (!prepareServiceData(
      userId: userId,
      pricingType: pricingType,
      isAvailable: isAvailable,
      serviceName: serviceName,
      experience: experience,
      pricing: pricing,
      discountedPrice: discountedPrice,
      description: description,
    )) {
      return;
    }

    final formState = state as AddServiceFormState;

    final model = AddServiceModel(
      categoryId: categoryId,
      userId: userId,
      pricingType: pricingType,
      serviceName: serviceName,
      serviceCategory: formState.selectedCategory!,
      relevantSkills: formState.selectedSkill!,
      experience: experience,
      pricing: pricing,
      discountedPrice: discountedPrice,
      description: description,
      serviceImage: _serviceImage!,
      certificate: _certificate!,
      isAvailable: isAvailable,
    );
    try {
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();
      final result = await _usecase.call(model);
      result.fold((response) {
        final isSuccess = response.data["success"] == true;
        progress?.dismiss();
        if (response.statusCode == 201 && isSuccess) {
          emit(AddServiceSuccess(
            categoryId: categoryId,
            userId: userId,
            pricingType: pricingType,
            isAvailable: isAvailable,
            serviceName: model.serviceName,
            serviceCategory: model.serviceCategory,
            relevantSkills: model.relevantSkills,
            experience: model.experience,
            pricing: model.pricing,
            discountedPrice: model.discountedPrice,
            description: model.description,
            serviceImage: model.serviceImage,
            certificate: model.certificate,
          ));
        } else {
          emit(AddserviceFailure(message: response.error.toString()));
        }
      }, (err) {
        progress?.dismiss();
        emit(AddserviceFailure(message: err.message.toString()));
      });
    } catch (e) {
      progress?.dismiss();
      emit(AddserviceFailure(message: e.toString()));
    }
  }
}
