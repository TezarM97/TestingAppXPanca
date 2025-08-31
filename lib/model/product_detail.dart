
import 'package:flutter/foundation.dart';
import 'package:testingappxpanca/model/product.dart';

class ProductDetail extends ChangeNotifier {
  ProductDetail({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  ProductDetailData? data;
  String? message;

  factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
        code: json["code"],
        success: json["success"],
        data: ProductDetailData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class ProductDetailData extends ChangeNotifier {
  ProductDetailData({
    this.sp,
    this.products,
    this.productReview,
    this.imgDetail,
    this.linkImgDefault,
    this.terjual,
    this.variant,
    this.wishProduct,
    this.selected,
  });

  List<Sp>? sp;
  ProductDetailProducts? products;
  List<ProductReview>? productReview;
  List<String>? imgDetail;
  String? linkImgDefault;
  int? terjual;
  List<Variant>? variant;
  int? wishProduct;
  List<ProductData>? selected;

  factory ProductDetailData.fromJson(Map<String, dynamic> json) =>
      ProductDetailData(
        sp: List<Sp>.from(json["sp"].map((x) => Sp.fromJson(x))),
        products: ProductDetailProducts.fromJson(json["products"]),
        productReview: List<ProductReview>.from(
            json["product_review"].map((x) => ProductReview.fromJson(x))),
        imgDetail: List<String>.from(json["imgDetail"].map((x) => x)),
        linkImgDefault: json["linkImgDefault"],
        terjual: json["terjual"],
        variant:
            List<Variant>.from(json["variant"].map((x) => Variant.fromJson(x))),
        wishProduct: json["wish_product"],
        selected: List<ProductData>.from(
            json['selected'].map((x) => ProductData.fromJson(x))),
        // selected: List<BuyOtherProducts>.from(
        //     json['selected'].map((x) => BuyOtherProducts.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "sp": List<dynamic>.from(sp!.map((x) => x.toJson())),
        "products": products!.toJson(),
        "product_review":
            List<dynamic>.from(productReview!.map((x) => x.toJson())),
        "imgDetail": List<dynamic>.from(imgDetail!.map((x) => x)),
        "linkImgDefault": linkImgDefault,
        "terjual": terjual,
        "variant": List<dynamic>.from(variant!.map((x) => x.toJson())),
        "wish_product": wishProduct,
        "selected": List<dynamic>.from(selected!.map((x) => x.toJson())),
      };
}

class ProductReview {
  ProductReview(
      {this.id,
      this.transactionId,
      this.productId,
      this.customerId,
      this.rate,
      this.description,
      this.isAnonymous,
      this.isActive,
      this.createdAt,
      this.updatedAt,
      this.name});

  int? id;
  int? transactionId;
  int? productId;
  int? customerId;
  int? rate;
  String? description;
  int? isAnonymous;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;

  factory ProductReview.fromJson(Map<String, dynamic> json) => ProductReview(
        id: json["id"],
        transactionId: json["transaction_id"],
        productId: json["product_id"],
        customerId: json["customer_id"],
        rate: json["rate"],
        description: json["description"],
        isAnonymous: json["is_anonymous"],
        isActive: json["is_active"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "transaction_id": transactionId,
        "product_id": productId,
        "customer_id": customerId,
        "rate": rate,
        "description": description,
        "is_anonymous": isAnonymous,
        "is_active": isActive,
        "created_at": createdAt!.toIso8601String(),
        "updated_at": updatedAt!.toIso8601String(),
        "name": name
      };
}

class ProductDetailProducts {
  ProductDetailProducts(
      {this.id,
      this.productId,
      this.name,
      this.type,
      this.principalId,
      this.amount,
      this.stock,
      this.weight,
      this.description,
      this.remindStock,
      this.isActive,
      this.linkToped,
      this.linkBlibli,
      this.linkJdId,
      this.mpText,
      this.is_flash_sale,
      this.flash_sale_image,
      this.flash_sale_date,
      this.thumbnail,
      this.permalink,
      this.unit,
      this.isImgdesc,
      this.cashComm,
      this.cashValue,
      this.commisionType,
      this.commisionFlag,
      this.isVarian,
      this.isWhStock,
      });

  int? id;
  String? productId;
  String? name;
  String? type;
  int? principalId;
  int? amount;
  int? stock;
  int? weight;
  String? description;
  String? linkBlibli;
  String? linkToped;
  String? linkJdId;
  String? mpText;
  int? remindStock;
  int? isActive;
  int? is_flash_sale;
  String? flash_sale_image;
  String? flash_sale_date;
  String? thumbnail;
  String? permalink;
  num? unit;
  bool? isImgdesc;
  int? cashComm;
  int? cashValue;
  String? commisionType;
  String? commisionFlag;
  int? isVarian;
  int? isWhStock;

  factory ProductDetailProducts.fromJson(Map<String, dynamic> json) =>
      ProductDetailProducts(
          id: json["id"],
          productId: json["product_id"],
          name: json["name"],
          type: json["type"],
          principalId: json["principal_id"],
          amount: json["amount"],
          stock: json["stock"],
          weight: json["weight"],
          description: json["description"],
          remindStock: json["remind_stock"],
          isActive: json["is_active"],
          linkBlibli: json["link_blibli"],
          linkToped: json["link_toped"],
          linkJdId: json["link_jdid"],
          mpText: json["mp_text"],
          is_flash_sale: json["is_flash_sale"],
          flash_sale_image: json["flash_sale_image"],
          flash_sale_date: json["flash_sale_date"],
          thumbnail: json["thumbnail"],
          permalink: json["permalink"],
          unit: json["unit"],
          isImgdesc: json["is_imgdesc"],
          cashComm: json["cash_comm"],
          cashValue: json["cash_value"],
          commisionType: json["commision_type"],
          commisionFlag: json["commision_flag"],
          isVarian: json["is_varian"],
          isWhStock: json["is_wh_stock"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "name": name,
        "type": type,
        "principal_id": principalId,
        "amount": amount,
        "stock": stock,
        "weight": weight,
        "description": description,
        "remind_stock": remindStock,
        "is_active": isActive,
        "link_blibli": linkBlibli,
        "link_toped": linkToped,
        "link_jdid": linkJdId,
        "mp_text": mpText,
        "is_flash_sale": is_flash_sale,
        "flash_sale_image": flash_sale_image,
        "flash_sale_date": flash_sale_date,
        "thumbnail": thumbnail,
        "permalink": permalink,
        "unit": unit,
        "is_imgdesc": isImgdesc,
        "cash_comm": cashComm,
        "cash_value": cashValue,
        "commision_type": commisionType,
        "commision_flag": commisionFlag,
        "is_varian": isVarian,
        "is_wh_stock": isWhStock,
      };
}

class BuyOtherProducts {
  BuyOtherProducts({
    this.id,
    this.productId,
    this.name,
    this.thumbnail,
    this.rate,
    this.type,
    this.principalId,
    this.amount,
    this.stock,
    this.weight,
    this.description,
    this.remindStock,
    this.isActive,
    this.isFavorite,
  });

  int? id;
  String? productId;
  String? name;
  String? thumbnail;
  String? rate;
  String? type;
  int? principalId;
  int? amount;
  int? stock;
  int? weight;
  String? description;
  int? remindStock;
  int? isActive;
  bool? isFavorite;

  factory BuyOtherProducts.fromJson(Map<String, dynamic> json) =>
      BuyOtherProducts(
        id: json["id"],
        productId: json["product_id"],
        name: json["name"],
        thumbnail: json['thumbnail'],
        rate: json['rate'],
        type: json["type"],
        principalId: json["principal_id"],
        amount: json["amount"],
        stock: json["stock"],
        weight: json["weight"],
        description: json["description"],
        remindStock: json["remind_stock"],
        isActive: json["is_active"],
        isFavorite: json["is_favourite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_id": productId,
        "name": name,
        "thumbnail": thumbnail,
        "rate": rate,
        "type": type,
        "principal_id": principalId,
        "amount": amount,
        "stock": stock,
        "weight": weight,
        "description": description,
        "remind_stock": remindStock,
        "is_active": isActive,
        "is_favourite": isFavorite,
      };
}

class Sp {
  Sp({
    this.spId,
    this.name,
  });

  int? spId;
  String? name;

  factory Sp.fromJson(Map<String, dynamic> json) => Sp(
        spId: json["sp_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "sp_id": spId,
        "name": name,
      };
}

class Variant {
  Variant({
    this.productId,
    this.name,
  });

  String? productId;
  String? name;

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        productId: json["product_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "name": name,
      };
}
// class ProductDetail {
//   ProductDetail({
//     this.code,
//     this.success,
//     this.data,
//     this.message,
//   });

//   int? code;
//   int? success;
//   ProductDetailData data;
//   String? message;

//   factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
//         code: json["code"],
//         success: json["success"],
//         data: ProductDetailData.fromJson(json["data"]),
//         message: json["message"],
//       );

//   Map<String, dynamic> toJson() => {
//         "code": code,
//         "success": success,
//         "data": data.toJson(),
//         "message": message,
//       };
// }

// class ProductDetailData extends ChangeNotifier {
//   ProductDetailData({
//     this.sp,
//     this.products,
//     this.productReview,
//     this.imgDetail,
//     this.linkImgDefault,
//   });

//   List<dynamic> sp;
//   List<dynamic> products;
//   List<dynamic> productReview;
//   List<dynamic> imgDetail;
//   String? linkImgDefault;

//   factory ProductDetailData.fromJson(Map<String, dynamic> json) =>
//       ProductDetailData(
//         sp: List<dynamic>.from(json["sp"].map((x) => x)),
//         products: List<dynamic>.from(json["products"].map((x) => x)),
//         productReview: List<dynamic>.from(json["product_review"].map((x) => x)),
//         imgDetail: List<dynamic>.from(json["imgDetail"].map((x) => x)),
//         linkImgDefault: json["linkImgDefault"],
//       );

//   Map<String, dynamic> toJson() => {
//         "sp": List<dynamic>.from(sp.map((x) => x)),
//         "products": List<dynamic>.from(products.map((x) => x)),
//         "product_review": List<dynamic>.from(productReview.map((x) => x)),
//         "imgDetail": List<dynamic>.from(imgDetail.map((x) => x)),
//         "linkImgDefault": linkImgDefault,
//       };
// }

class QuotaWarehouse {
  QuotaWarehouse({
    this.name,
    this.stock,
  });

  String? name;
  int? stock;

  factory QuotaWarehouse.fromJson(Map<String, dynamic> json) => QuotaWarehouse(
        name: json["name"],
        stock: json["stock"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "stock": stock,
      };
}