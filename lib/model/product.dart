class Product {
  Product({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  Data? data;
  String? message;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        code: json["code"],
        success: json["success"],
        data: Data.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class Products {
  final int code;
  final ProductsData? data;
  final String? error;
  final String message;

  Products({
    required this.code,
    this.data,
    this.error,
    required this.message,
  });

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      code: json['code'],
      data: json['data'] != null ? ProductsData.fromJson(json['data']) : null,
      error: json['error'],
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'data': data?.toJson(),
        'error': error,
        'message': message,
      };
}


class BestSeller {
  BestSeller(
      {this.name,
      this.thumbnail,
      this.rate,
      this.type,
      this.principalId,
      this.amount,
      this.stock,
      this.remindStock,
      this.productId,
      this.isFavorite});

  String? name;
  String? thumbnail;
  String? rate;
  String? type;
  int? principalId;
  int? amount;
  int? stock;
  int? remindStock;
  String? productId;
  bool? isFavorite;

  factory BestSeller.fromJson(Map<String, dynamic> json) => BestSeller(
        name: json["name"],
        thumbnail: json["thumbnail"],
        rate: json["rate"],
        type: json["type"],
        principalId: json["principal_id"],
        amount: json["amount"],
        stock: json["stock"],
        remindStock: json["remind_stock"],
        productId: json["product_id"],
        isFavorite: json["is_favorite"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "thumbnail": thumbnail,
        "rate": rate,
        "type": type,
        "principal_id": principalId,
        "amount": amount,
        "stock": stock,
        "remind_stock": remindStock,
        "product_id": productId,
        "is_favorite": isFavorite,
      };
}

class Data {
  Data({
    this.maxPage,
    this.principals,
    this.linkImgDefault,
    this.products,
  });

  MaxPage? maxPage;
  List<Principal>? principals;
  String? linkImgDefault;
  List<ProductData>? products;

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        maxPage: MaxPage.fromJson(json["max_page"]),
        principals: List<Principal>.from(
            json["principals"].map((x) => Principal.fromJson(x))),
        linkImgDefault: json["linkImgDefault"],
        products: List<ProductData>.from(
            json["products"].map((x) => ProductData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "max_page": maxPage!.toJson(),
        "principals": List<dynamic>.from(principals!.map((x) => x.toJson())),
        "linkImgDefault": linkImgDefault,
        "products": List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class MaxPage {
  MaxPage({
    this.maxPage,
    this.minAmount,
    this.maxAmount,
  });

  int? maxPage;
  int? minAmount;
  int? maxAmount;

  factory MaxPage.fromJson(Map<String, dynamic> json) => MaxPage(
        maxPage: json["max_page"],
        minAmount: json["min_amount"],
        maxAmount: json["max_amount"],
      );

  Map<String, dynamic> toJson() => {
        "max_page": maxPage,
        "min_amount": minAmount,
        "max_amount": maxAmount,
      };
}

class Principal {
  Principal({
    this.principalId,
    this.title,
    this.sumProduct,
  });

  int? principalId;
  String? title;
  int? sumProduct;

  factory Principal.fromJson(Map<String, dynamic> json) => Principal(
        principalId: json["principal_id"],
        title: json["title"],
        sumProduct: json["sum_product"],
      );

  Map<String, dynamic> toJson() => {
        "principal_id": principalId,
        "title": title,
        "sum_product": sumProduct,
      };
}

class ProductsData {
  final int id;
  final String nama;
  final List<String> thumbnail;
  final int categoryId;
  final int harga;
  final int diskon;
  final int totalHarga;
  final String deskripsi;

  ProductsData({
    required this.id,
    required this.nama,
    required this.thumbnail,
    required this.categoryId,
    required this.harga,
    required this.diskon,
    required this.totalHarga,
    required this.deskripsi,
  });

  factory ProductsData.fromJson(Map<String, dynamic> json) {
    return ProductsData(
      id: json['id'],
      nama: json['nama'],
      thumbnail: json['images'] != null
          ? [json['images'].toString()] // selalu jadi List
          : [],
      categoryId: json['category_id'],
      harga: json['harga'],
      diskon: json['diskon'],
      totalHarga: json['total_harga'],
      deskripsi: json['deskripsi'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nama': nama,
        'images': thumbnail,
        'category_id': categoryId,
        'harga': harga,
        'diskon': diskon,
        'total_harga': totalHarga,
        'deskripsi': deskripsi,
      };
}


class ProductData {
  ProductData(
      {this.name,
      this.thumbnail,
      this.category_id,
      this.harga,
      this.productId,
      this.diskon,
      this.harga_total,
      this.cat_name,
      this.deskripsi});

  String? name;
  String? deskripsi;
  String? thumbnail;
  int? category_id;
  int? harga;
  String? productId;
  int? diskon;
  int? harga_total;
  String? cat_name;

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
      name: json["nama"],
      thumbnail: json["images"] == null ? null : json['images'],
      category_id: json["category_id"],
      harga: json["harga"],
      productId: json["id"].toString(),
      diskon: json["diskon"],
      harga_total: json["total_harga"],
      cat_name: json["name_cat"],
      deskripsi: json["deskripsi"]);

  Map<String, dynamic> toJson() => {
        "nama": name,
        "images": thumbnail,
        "category_id": category_id,
        "harga": harga,
        "id": productId,
        "diskon": diskon,
        "total_harga": harga_total,
        "cat_name": cat_name,
        "deskripsi": deskripsi
      };
}

// GETWISHLIST
class GetWishList {
  GetWishList({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  GetWishListData? data;
  String? message;

  factory GetWishList.fromJson(Map<String, dynamic> json) => GetWishList(
        code: json["code"],
        success: json["success"],
        data: GetWishListData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class GetWishListData {
  GetWishListData({
    this.maxPage,
    this.prodPerPage,
    this.linkImgDefault,
    this.products,
  });

  List<MaxPageWish>? maxPage;
  int? prodPerPage;
  String? linkImgDefault;
  List<ProductWish>? products;

  factory GetWishListData.fromJson(Map<String, dynamic> json) =>
      GetWishListData(
        maxPage: List<MaxPageWish>.from(
            json["max_page"].map((x) => MaxPageWish.fromJson(x))),
        prodPerPage: json["prod_per_page"],
        linkImgDefault: json["linkImgDefault"],
        products: List<ProductWish>.from(
            json["products"].map((x) => Product.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "max_page": List<dynamic>.from(maxPage!.map((x) => x.toJson())),
        "prod_per_page": prodPerPage,
        "linkImgDefault": linkImgDefault,
        "products": List<dynamic>.from(products!.map((x) => x.toJson())),
      };
}

class MaxPageWish {
  MaxPageWish({
    this.maxPage,
  });

  int? maxPage;

  factory MaxPageWish.fromJson(Map<String, dynamic> json) => MaxPageWish(
        maxPage: json["max_page"],
      );

  Map<String, dynamic> toJson() => {
        "max_page": maxPage,
      };
}

class ProductWish {
  ProductWish({
    this.name,
    this.thumbnail,
    this.rate,
    this.type,
    this.principalId,
    this.amount,
    this.stock,
    this.remindStock,
    this.productId,
  });

  String? name;
  String? thumbnail;
  String? rate;
  String? type;
  int? principalId;
  int? amount;
  int? stock;
  int? remindStock;
  String? productId;

  factory ProductWish.fromJson(Map<String, dynamic> json) => ProductWish(
        name: json["name"],
        thumbnail: json["thumbnail"],
        rate: json["rate"],
        type: json["type"],
        principalId: json["principal_id"],
        amount: json["amount"],
        stock: json["stock"],
        remindStock: json["remind_stock"],
        productId: json["product_id"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "thumbnail": thumbnail,
        "rate": rate,
        "type": type,
        "principal_id": principalId,
        "amount": amount,
        "stock": stock,
        "remind_stock": remindStock,
        "product_id": productId,
      };
}

//TOGGLE WISH
class ToggleWishlist {
  ToggleWishlist({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  ToggleWishlistData? data;
  String? message;

  factory ToggleWishlist.fromJson(Map<String, dynamic> json) => ToggleWishlist(
        code: json["code"],
        success: json["success"],
        data: ToggleWishlistData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class ToggleWishlistData {
  ToggleWishlistData({
    this.toggle,
    this.message,
  });

  int? toggle;
  String? message;

  factory ToggleWishlistData.fromJson(Map<String, dynamic> json) =>
      ToggleWishlistData(
        toggle: json["toggle"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "toggle": toggle,
        "message": message,
      };
}

// ADD WISH
class AddWishlist {
  AddWishlist({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  String? data;
  String? message;

  factory AddWishlist.fromJson(Map<String, dynamic> json) => AddWishlist(
        code: json["code"],
        success: json["success"],
        data: json["data"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data,
        "message": message,
      };
}

// RE WISH
class ReWishlist {
  ReWishlist({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  String? data;
  String? message;

  factory ReWishlist.fromJson(Map<String, dynamic> json) => ReWishlist(
        code: json["code"],
        success: json["success"],
        data: json["data"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data,
        "message": message,
      };
}

class CheckProduct {
  CheckProduct({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  List<String>? data;
  String? message;

  factory CheckProduct.fromJson(Map<String, dynamic> json) => CheckProduct(
        code: json["code"],
        success: json["success"],
        data: List<String>.from(json["data"].map((x) => x)),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": List<dynamic>.from(data!.map((x) => x)),
        "message": message,
      };
}

class StockProduct {
  final String? code;
  final String? name;
  final String? principal;
  final String? total;
  final String? jkt;
  final String? sby;
  final String? mks;
  final String? bpn;
  final String? mdn;
  final String? bdg;
  final String? lpg;
  final String? mlg;
  final String? smg;
  final String? bkl;
  final String? pkb;

  StockProduct({
    this.code,
    this.name,
    this.principal,
    this.total,
    this.jkt,
    this.sby,
    this.mks,
    this.bpn,
    this.mdn,
    this.bdg,
    this.lpg,
    this.mlg,
    this.smg,
    this.bkl,
    this.pkb,
  });

  factory StockProduct.fromJson(Map<String, dynamic> data) {
    return StockProduct(
      code: data['code'],
      name: data['name'],
      principal: data['principal'],
      total: data['total'],
      jkt: data['JKT'],
      sby: data['SBY'],
      mks: data['MKS'],
      bpn: data['BPN'],
      mdn: data['MDN'],
      bdg: data['BDG'],
      lpg: data['LPG'],
      mlg: data['MLG'],
      smg: data['SMG'],
      bkl: data['BKL'],
      pkb: data['PKB'],
    );
  }
}
