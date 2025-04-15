import 'package:beatask_flutter/gen/assets.gen.dart';

class ServiceGategoriesModel {
  final String image;
  final String text;
  ServiceGategoriesModel({required this.image, required this.text});

  static List<ServiceGategoriesModel> serviceList = [
    ServiceGategoriesModel(
        image: Assets.images.professional.image1.path,
        text: "Home Improvement"),
    ServiceGategoriesModel(
        image: Assets.images.professional.image2.path,
        text: "Cleaning Services"),
    ServiceGategoriesModel(
        image: Assets.images.professional.image3.path,
        text: "IT & Graphic Design"),
    ServiceGategoriesModel(
        image: Assets.images.professional.image4.path, text: "Wellness"),
    ServiceGategoriesModel(
        image: Assets.images.professional.image5.path,
        text: "Pet Care Services"),
    ServiceGategoriesModel(
        image: Assets.images.professional.image6.path,
        text: "Plumbing Services"),
  ];
}
