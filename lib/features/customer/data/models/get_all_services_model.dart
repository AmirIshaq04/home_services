// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

GetAllServicesModel getAllServicesModelFromJson(String str) =>
    GetAllServicesModel.fromJson(json.decode(str));

String getServicesModelToJson(GetAllServicesModel data) =>
    json.encode(data.toJson());

class GetAllServicesModel {
  bool success;
  int count;
  List<Data> data;

  GetAllServicesModel({
    required this.success,
    required this.count,
    required this.data,
  });

  factory GetAllServicesModel.fromJson(Map<String, dynamic> json) =>
      GetAllServicesModel(
        success: json["success"],
        count: json["count"],
        data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "count": count,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Data {
  bool isRemote;
  String id;
  String serviceName;
  String serviceCategory;
  List<String?> relevantSkills;
  int experience;
  int pricing;
  double discountedPrice;
  String serviceImage;
  String certificate;
  Description description;
  DateTime createdAt;
  int v;
  String? serviceSubcategory;
  PricingType? pricingType;

  Data({
    required this.isRemote,
    required this.id,
    required this.serviceName,
    required this.serviceCategory,
    required this.relevantSkills,
    required this.experience,
    required this.pricing,
    required this.discountedPrice,
    required this.serviceImage,
    required this.certificate,
    required this.description,
    required this.createdAt,
    required this.v,
    this.serviceSubcategory,
    this.pricingType,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        isRemote: json["isRemote"],
        id: json["_id"],
        serviceName: json["serviceName"],
        serviceCategory: json["serviceCategory"],
        relevantSkills:
            List<String?>.from(json["relevantSkills"].map((x) => x)),
        experience: json["experience"],
        pricing: json["pricing"],
        discountedPrice: json["discountedPrice"]?.toDouble(),
        serviceImage: json["serviceImage"],
        certificate: json["certificate"],
        description: descriptionValues.map[json["description"]]!,
        createdAt: DateTime.parse(json["createdAt"]),
        v: json["__v"],
        serviceSubcategory: json["serviceSubcategory"],
        pricingType: pricingTypeValues.map[json["pricingType"]]!,
      );

  Map<String, dynamic> toJson() => {
        "isRemote": isRemote,
        "_id": id,
        "serviceName": serviceName,
        "serviceCategory": serviceCategory,
        "relevantSkills": List<dynamic>.from(relevantSkills.map((x) => x)),
        "experience": experience,
        "pricing": pricing,
        "discountedPrice": discountedPrice,
        "serviceImage": serviceImage,
        "certificate": certificate,
        "description": descriptionValues.reverse[description],
        "createdAt": createdAt.toIso8601String(),
        "__v": v,
        "serviceSubcategory": serviceSubcategory,
        "pricingType": pricingTypeValues.reverse[pricingType],
      };
}

enum Description { PROFESSIOANL_CARPET_CLEANING_SERVICE_USING, YES }

final descriptionValues = EnumValues({
  "Professioanl Carpet Cleaning Service using ":
      Description.PROFESSIOANL_CARPET_CLEANING_SERVICE_USING,
  "yes": Description.YES
});

enum PricingType { HOURLY }

final pricingTypeValues = EnumValues({"hourly": PricingType.HOURLY});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
