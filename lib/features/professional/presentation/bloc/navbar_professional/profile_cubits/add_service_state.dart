import 'dart:io';

import 'package:equatable/equatable.dart';

abstract class AddServiceState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddServiceInitial extends AddServiceState {}

class AddServiceLoading extends AddServiceState {}

class AddServiceSuccess extends AddServiceState {
  final String serviceName;
  final String userId;
  final bool isAvailable;
  final String pricingType;
  final String serviceCategory;
  final List<String> relevantSkills;
  final int experience;
  final double pricing;
  final double discountedPrice;
  final String description;
  final File serviceImage;
  final File certificate;
  final String categoryId;

  AddServiceSuccess(
      {required this.categoryId,
      required this.pricingType,
      required this.serviceName,
      required this.userId,
      required this.serviceCategory,
      this.isAvailable = true,
      required this.relevantSkills,
      required this.experience,
      required this.pricing,
      required this.discountedPrice,
      required this.description,
      required this.serviceImage,
      required this.certificate});

  AddServiceSuccess copyWith({
    String? serviceName,
    String? userId,
    bool? isAvailable,
    String? pricingType,
    String? serviceCategory,
    List<String>? relevantSkills,
    int? experience,
    double? pricing,
    double? discountedPrice,
    String? description,
    File? serviceImage,
    File? certificate,
    String? categoryId,
  }) {
    return AddServiceSuccess(
      userId: userId ?? this.userId,
      isAvailable: isAvailable ?? this.isAvailable,
      pricingType: pricingType ?? this.pricingType,
      serviceName: serviceName ?? this.serviceName,
      serviceCategory: serviceCategory ?? this.serviceCategory,
      relevantSkills: relevantSkills ?? this.relevantSkills,
      experience: experience ?? this.experience,
      pricing: pricing ?? this.pricing,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      description: description ?? this.description,
      serviceImage: serviceImage ?? this.serviceImage,
      certificate: certificate ?? this.certificate,
      categoryId: categoryId ?? this.categoryId,
    );
  }

  @override
  List<Object?> get props => [
        pricingType,
        serviceName,
        serviceCategory,
        relevantSkills,
        experience,
        pricing,
        discountedPrice,
        description,
        serviceImage,
        certificate,
        isAvailable,
        categoryId
      ];
}

class AddServiceFormState extends AddServiceState {
  final String? selectedCategoryName;
  final List<String> categories;
  final String? selectedCategory;
  final bool isAvailable;
  final List<String>? selectedSkill;
  final List<String> skillOptions;
  final String? experienceError;
  final String? priceError;
  final String? discountError;
  final File? serviceImage;
  final File? certificate;

  AddServiceFormState({
    this.categories = const [],
    this.experienceError,
    this.priceError,
    this.isAvailable = true,
    this.discountError,
    this.selectedCategory,
    this.selectedSkill = const [],
    this.skillOptions = const [],
    this.selectedCategoryName,
    this.serviceImage,
    this.certificate,
  });

  AddServiceFormState copyWith({
    String? selectedCategoryName,
    List<String>? categories,
    String? experienceError,
    bool? isAvailable,
    String? priceError,
    String? discountError,
    String? selectedCategory,
    List<String>? selectedSkill,
    List<String>? skillOptions,
    File? serviceImage,
    File? certificate,
  }) {
    return AddServiceFormState(
      selectedCategoryName: selectedCategoryName ?? this.selectedCategoryName,
      categories: categories ?? this.categories,
      isAvailable: isAvailable ?? this.isAvailable,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      skillOptions: skillOptions ?? this.skillOptions,
      selectedSkill: selectedSkill ?? this.selectedSkill,
      experienceError: experienceError,
      priceError: priceError,
      discountError: discountError,
      serviceImage: serviceImage ?? this.serviceImage,
      certificate: certificate ?? this.certificate,
    );
  }

  @override
  List<Object?> get props => [
        selectedCategoryName,
        categories,
        selectedCategory,
        selectedSkill,
        skillOptions,
        discountError,
        priceError,
        experienceError,
        isAvailable,
        serviceImage,
        certificate
      ];
}

class AddServiceAvailabilityUpdated extends AddServiceState {
  final bool isAvailable;

  AddServiceAvailabilityUpdated(this.isAvailable);

  @override
  List<Object?> get props => [isAvailable];
}

class AddserviceFailure extends AddServiceState {
  final String message;

  AddserviceFailure({required this.message});
  @override
  List<Object?> get props => [message];
}
