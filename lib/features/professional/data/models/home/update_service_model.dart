// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

UpdateServiceModel updateServiceFromJson(String str) => UpdateServiceModel.fromJson(json.decode(str));

String updateServiceToJson(UpdateServiceModel data) => json.encode(data.toJson());

class UpdateServiceModel {
    bool success;
    Data data;

    UpdateServiceModel({
        required this.success,
        required this.data,
    });

    factory UpdateServiceModel.fromJson(Map<String, dynamic> json) => UpdateServiceModel(
        success: json["success"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "data": data.toJson(),
    };
}

class Data {
    String id;
    String serviceName;
    String serviceCategory;
    List<String> relevantSkills;
    int experience;
    int pricing;
    String pricingType;
    int discountedPrice;
    String serviceImage;
    String certificate;
    String description;
    bool isRemote;
    DateTime createdAt;
    int v;

    Data({
        required this.id,
        required this.serviceName,
        required this.serviceCategory,
        required this.relevantSkills,
        required this.experience,
        required this.pricing,
        required this.pricingType,
        required this.discountedPrice,
        required this.serviceImage,
        required this.certificate,
        required this.description,
        required this.isRemote,
        required this.createdAt,
        required this.v,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        serviceName: json["serviceName"],
        serviceCategory: json["serviceCategory"],
        relevantSkills: List<String>.from(json["relevantSkills"].map((x) => x)),
        experience: json["experience"],
        pricing: json["pricing"],
        pricingType: json["pricingType"],
        discountedPrice: json["discountedPrice"],
        serviceImage: json["serviceImage"],
        certificate: json["certificate"],
        description: json["description"],
        isRemote: json["isRemote"],
        createdAt: DateTime.parse(json["createdAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "serviceName": serviceName,
        "serviceCategory": serviceCategory,
        "relevantSkills": List<dynamic>.from(relevantSkills.map((x) => x)),
        "experience": experience,
        "pricing": pricing,
        "pricingType": pricingType,
        "discountedPrice": discountedPrice,
        "serviceImage": serviceImage,
        "certificate": certificate,
        "description": description,
        "isRemote": isRemote,
        "createdAt": createdAt.toIso8601String(),
        "__v": v,
    };
}
