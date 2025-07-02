// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

ShowCategoriesModel welcomeFromJson(String str) => ShowCategoriesModel.fromJson(json.decode(str));

String welcomeToJson(ShowCategoriesModel data) => json.encode(data.toJson());

class ShowCategoriesModel {
    bool success;
    int count;
    int total;
    int page;
    int pages;
    List<Data> data;

    ShowCategoriesModel({
        required this.success,
        required this.count,
        required this.total,
        required this.page,
        required this.pages,
        required this.data,
    });

    factory ShowCategoriesModel.fromJson(Map<String, dynamic> json) => ShowCategoriesModel(
        success: json["success"],
        count: json["count"],
        total: json["total"],
        page: json["page"],
        pages: json["pages"],
        data: List<Data>.from(json["data"].map((x) => Data.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "count": count,
        "total": total,
        "page": page,
        "pages": pages,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Data {
    String id;
    String name;
    List<String> subcategories;
    String image;
    DateTime createdAt;
    DateTime updatedAt;
    int v;

    Data({
        required this.id,
        required this.name,
        required this.subcategories,
        required this.image,
        required this.createdAt,
        required this.updatedAt,
        required this.v,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        name: json["name"],
        subcategories: List<String>.from(json["subcategories"].map((x) => x)),
        image: json["image"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "subcategories": List<dynamic>.from(subcategories.map((x) => x)),
        "image": image,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
    };
}
