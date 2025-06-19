import 'dart:io';

import 'package:beatask_flutter/core/services/navigation/navigation.dart';
import 'package:beatask_flutter/features/professional/data/models/add_services_models.dart';
import 'package:beatask_flutter/features/professional/domain/usecases/add_service_usecase.dart';
import 'package:beatask_flutter/features/professional/presentation/bloc/navbar_professional/profile_cubits/add_service_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_progress_hud/flutter_progress_hud.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AddServiceCubit extends Cubit<AddServiceState> {
  final AddServiceUsecase _usecase;

  AddServiceCubit(
    this._usecase,
  ) : super(AddServiceInitial());
  File? _serviceImage;
  File? _certificate;
  bool get hasImage => _serviceImage != null;
  bool get hasCertificate => _certificate != null;
  final Map<String, List<String>> categorySkillsMap = {
    'Home Improvement': [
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
    'Wellness': [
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
    'Pets': [
      'Dog Walking',
      'Pet Sitting',
      'Grooming',
      'Dog Daycare',
      'Dog Training',
    ],
    'Business': [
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
    'IT and Graphic Design': [
      'Animation',
      'Graphic Design',
      'Logo Design',
      'Presentation Design',
      'Software Development',
      'Social Media Marketing',
      'Web Design',
      'Writing and Editing Services',
    ],
    'Events': [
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
    'Lessons': [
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
    'Legal': [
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
    'Troubleshooting and Repair': [
      'Computer Troubleshooting',
      'Data Retrieval',
      'Mobile Device Repair',
      'Fitness Equipment Fix',
      'Repair',
      'Appliance Setup',
      'Network Support',
    ],
    'Personal': [
      'CV writing',
      'House and Dog sitter',
      'Private Investigation',
      'Photography',
      'Individual Tax Preparation',
    ],
  };

//

  void selectedCategory(String category) {
    final skills = categorySkillsMap[category] ?? [];
    emit(AddServiceFormState(
      selectedCategory: category,
      skillOptions: skills,
      selectedSkill: null,
    ));
  }

  void selectSkill(String skill) {
    final current = state as AddServiceFormState;
    emit(current.copyWith(selectedSkill: skill));
  }

  void addImage(File image) {
    _serviceImage = image;
  }

  void addCertificate(File certificate) {
    _certificate = certificate;
  }

  bool prepareServiceData({
    required String serviceName,
    required String pricingType,
    required int experience,
    required double pricing,
    required double discountedPrice,
    required String description,
  }) {
    final current = state;
    if (current is AddServiceFormState) {
      if (current.selectedCategory == null || current.selectedSkill == null) {
        emit(AddserviceFailure(message: "Please select category and skill"));
        return false;
      }

      if (_serviceImage == null || _certificate == null) {
        emit(AddserviceFailure(message: "Please add image and certificate"));
        return false;
      }

      emit(AddServiceSuccess(
        pricingType: pricingType,
        serviceName: serviceName,
        serviceCategory: current.selectedCategory!,
        relevantSkills: [current.selectedSkill!],
        experience: experience,
        pricing: pricing,
        discountedPrice: discountedPrice,
        description: description,
        serviceImage: _serviceImage!,
        certificate: _certificate!,
      ));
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
  }) async {
    final progress = ProgressHUD.of(navigationService.context);

    if (!prepareServiceData(
      pricingType: pricingType,
      serviceName: serviceName,
      experience: experience,
      pricing: pricing,
      discountedPrice: discountedPrice,
      description: description,
    )) {
      return;
    }

    final current = state as AddServiceSuccess;

    final model = AddServiceModel(
      pricingType: pricingType,
      serviceName: current.serviceName,
      serviceCategory: current.serviceCategory,
      relevantSkills: current.relevantSkills,
      experience: current.experience,
      pricing: current.pricing,
      discountedPrice: current.discountedPrice,
      description: current.description,
      serviceImage: current.serviceImage,
      certificate: current.certificate,
    );

    try {
      FocusManager.instance.primaryFocus?.unfocus();
      progress?.show();

      final result = await _usecase.call(model);

      result.fold((response) {
        final isSuccess = response.data["success"] == true;
        progress?.dismiss();

        if (response.statusCode == 201 && isSuccess) {
          Fluttertoast.showToast(msg: "New Service has been added");
        } else {
          emit(AddserviceFailure(message: response.error.toString()));
        }
      }, (err) {
        progress?.dismiss();
        Fluttertoast.showToast(msg: err.message.toString());
        emit(AddserviceFailure(message: err.message.toString()));
      });
    } catch (e) {
      progress?.dismiss();
      Fluttertoast.showToast(msg: e.toString());
      emit(AddserviceFailure(message: e.toString()));
    }
  }
}
