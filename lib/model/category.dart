import 'package:flutter/cupertino.dart';

class Category extends ChangeNotifier {
  Category({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  List<CategoryData>? data;
  String? message;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        code: json["code"],
        success: json["success"],
        data: List<CategoryData>.from(
            json["data"].map((x) => CategoryData.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
      };
}

class CategoryData {
  CategoryData({
    this.categoryId,
    this.title,
    this.img,
  });

  int? categoryId;
  String? title;
  String? img;

  factory CategoryData.fromJson(Map<String, dynamic> json) => CategoryData(
        categoryId: json["category_id"],
        title: json["title"],
        img: json["img"],
      );

  Map<String, dynamic> toJson() => {
        "category_id": categoryId,
        "title": title,
        "img": img,
      };
}
