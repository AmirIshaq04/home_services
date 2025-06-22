import 'package:beatask_flutter/gen/assets.gen.dart';

class ServiceCategoriesModel {
  final String image;
  final String text;
  ServiceCategoriesModel({required this.image, required this.text});

  static List<ServiceCategoriesModel> serviceList = [
    ServiceCategoriesModel(
        image: Assets.images.professional.image1.path,
        text: "Home Improvement"),
    ServiceCategoriesModel(
        image: Assets.images.professional.image2.path,
        text: "Cleaning Services"),
    ServiceCategoriesModel(
        image: Assets.images.professional.image3.path,
        text: "IT & Graphic Design"),
    ServiceCategoriesModel(
        image: Assets.images.professional.image4.path, text: "Wellness"),
    ServiceCategoriesModel(
        image: Assets.images.professional.image5.path,
        text: "Pet Care Services"),
    ServiceCategoriesModel(
        image: Assets.images.professional.image6.path,
        text: "Plumbing Services"),
  ];
}
