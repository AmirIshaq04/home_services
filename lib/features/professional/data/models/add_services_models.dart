import 'dart:io';

import 'package:dio/dio.dart';

class AddServiceModel {
  final String categoryId;
  final String serviceName;
  final String pricingType;
  final String serviceCategory;
  final List<String> relevantSkills;
  final int experience;
  final double pricing;
  final double discountedPrice;
  final String description;
  final File serviceImage;
  final File certificate;
  final String userId;
  final bool isAvailable;

  AddServiceModel({
    required this.categoryId,
    required this.serviceName,
    required this.serviceCategory,
    required this.relevantSkills,
    required this.pricingType,
    required this.isAvailable,
    required this.experience,
    required this.pricing,
    required this.userId,
    required this.discountedPrice,
    required this.description,
    required this.serviceImage,
    required this.certificate,
  });

  Future<FormData> toFormData() async {
    return FormData.fromMap({
      "categoryId": categoryId,
      "userId": userId,
      "pricingType": pricingType,
      "serviceName": serviceName,
      "serviceCategory": serviceCategory,
      "relevantSkills": relevantSkills,
      "experience": experience,
      "pricing": pricing,
      "discountedPrice": discountedPrice,
      "description": description,
      "isAvailable": isAvailable,
      "serviceImage": await MultipartFile.fromFile(
        serviceImage.path,
        filename: serviceImage.path.split('/').last,
      ),
      "certificate": await MultipartFile.fromFile(
        certificate.path,
        filename: certificate.path.split('/').last,
      ),
    });
  }
}
