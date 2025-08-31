// LIST VOUCHER
class ListVoucher {
  ListVoucher({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  ListVoucherData? data;
  String? message;

  factory ListVoucher.fromJson(Map<String, dynamic> json) => ListVoucher(
        code: json["code"],
        success: json["success"],
        data: ListVoucherData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class ListVoucherData {
  ListVoucherData({
    this.vouchers,
    this.maxData,
    this.maxPage,
    this.type,
    this.availCount,
    this.error,
  });

  List<VoucherElement>? vouchers;
  int? maxData;
  int? maxPage;
  String? type;
  int? availCount;
  String? error;

  factory ListVoucherData.fromJson(Map<String, dynamic> json) =>
      ListVoucherData(
        vouchers: List<VoucherElement>.from(
            json["vouchers"].map((x) => VoucherElement.fromJson(x))),
        maxData: json["max_data"],
        maxPage: json["max_page"],
        type: json["type"],
        availCount: json["availCount"],
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "vouchers": List<dynamic>.from(vouchers!.map((x) => x.toJson())),
        "max_data": maxData,
        "max_page": maxPage,
        "type": type,
        "availCount": availCount,
        "error": error,
      };
}

class VoucherElement {
  VoucherElement({
    this.id,
    this.customerType,
    this.productType,
    this.orderType,
    this.voucherType,
    this.discountType,
    this.discount,
    this.discountMaxAmount,
    this.amount,
    this.quota,
    this.expired,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.minimumPurchase,
    this.voucherLimit,
    this.label,
    this.notificationMessage,
    this.promoVoucherId,
    this.email,
    this.phone,
    this.name,
  });

  int? id;
  String? customerType;
  String? productType;
  String? orderType;
  String? voucherType;
  String? discountType;
  int? discount;
  int? discountMaxAmount;
  int? amount;
  int? quota;
  DateTime? expired;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? minimumPurchase;
  String? voucherLimit;
  String? label;
  String? notificationMessage;
  int? promoVoucherId;
  dynamic email;
  dynamic phone;
  dynamic name;

  factory VoucherElement.fromJson(Map<String, dynamic> json) => VoucherElement(
        id: json["id"],
        customerType: json["customer_type"],
        productType: json["product_type"],
        orderType: json["order_type"],
        voucherType: json["voucher_type"],
        discountType: json["discount_type"],
        discount: json["discount"],
        discountMaxAmount: json["discount_max_amount"],
        amount: json["amount"],
        quota: json["quota"],
        expired: DateTime.parse(json["expired"]),
        isActive: json["is_active"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        minimumPurchase: json["minimum_purchase"],
        voucherLimit: json["voucher_limit"],
        label: json["label"],
        notificationMessage: json["notification_message"],
        promoVoucherId: json["promo_voucher_id"],
        email: json["email"],
        phone: json["phone"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "customer_type": customerType,
        "product_type": productType,
        "order_type": orderType,
        "voucher_type": voucherType,
        "discount_type": discountType,
        "discount": discount,
        "discount_max_amount": discountMaxAmount,
        "amount": amount,
        "quota": quota,
        "expired": expired!.toIso8601String(),
        "is_active": isActive,
        "created_at": createdAt!.toIso8601String(),
        "updated_at": updatedAt!.toIso8601String(),
        "minimum_purchase": minimumPurchase,
        "voucher_limit": voucherLimit,
        "label": label,
        "notification_message": notificationMessage,
        "promo_voucher_id": promoVoucherId,
        "email": email,
        "phone": phone,
        "name": name,
      };
}

// GET VOUCHER CART
class GetVoucher {
  GetVoucher({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  GetVoucherData? data;
  String? message;

  factory GetVoucher.fromJson(Map<String, dynamic> json) => GetVoucher(
        code: json["code"],
        success: json["success"],
        data: GetVoucherData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}
class GetIndexVoucher {
  GetIndexVoucher({
    this.idProduk,
    this.kodeProduk,
    this.namaProduk,
    required this.data,
  });

  int? idProduk;
  String? kodeProduk;
  String? namaProduk;
  List<VoucherCart> data;

  factory GetIndexVoucher.fromJson(Map<String, dynamic> json) => GetIndexVoucher(
        idProduk: json['id_product'],
        kodeProduk: json['kode_product'],
        namaProduk: json['nama_product'],
        data: List<VoucherCart>.from(
            json["vouchers"].map((x) => VoucherCart.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id_product" : idProduk,
        "kode_product" : kodeProduk,
        "nama_product" : namaProduk,
        "data": List<VoucherCart>.from(data.map((x) => x.toJson())),
      };
}


class GetVoucherData {
  GetVoucherData({
    this.vouchers,
    // this.selected,
    this.error,
  });

  List<VoucherCart>? vouchers;
  // List<dynamic> selected;
  dynamic error;

  factory GetVoucherData.fromJson(Map<String, dynamic> json) => GetVoucherData(
        vouchers: List<VoucherCart>.from(
            json["vouchers"].map((x) => VoucherCart.fromJson(x))),
        // selected: List<dynamic>.from(json["selected"].map((x) => x)),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "vouchers": List<dynamic>.from(vouchers!.map((x) => x.toJson())),
        // "selected": List<dynamic>.from(selected.map((x) => x)),
        "error": error,
      };
}

class VoucherCart {
  VoucherCart({
    this.voucherId,
    this.productsId,
    this.expired,
    this.voucherLabel,
    this.voucherDesc,
    this.selected,
    this.cartIdSelected,
    this.amount,

  });

  int? voucherId;
  int? productsId;
  DateTime? expired;
  String? voucherLabel;
  String? voucherDesc;
  bool? selected;
  dynamic cartIdSelected;
  int? amount;


  factory VoucherCart.fromJson(Map<String, dynamic> json) => VoucherCart(
        voucherId: json["voucher_id"],
        productsId: json["product_id"],
        expired: DateTime.parse(json["expired"]),
        voucherLabel: json["voucher_label"],
        voucherDesc: json["voucher_desc"],
        selected: json["selected"],
        amount: json["nilai_voucher"],
        cartIdSelected: json["cart_id_selected"],
      );

  Map<String, dynamic> toJson() => {
        "voucher_id": voucherId,
        "product_id": productsId,
        "expired": expired!.toIso8601String(),
        "voucher_label": voucherLabel,
        "voucher_desc": voucherDesc,
        "selected": selected,
        "nilai_voucher" :amount,
        "cart_id_selected": cartIdSelected,
      };
}

// USE VOUCHER CART
class UseVoucher {
  UseVoucher({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  UseVoucherData? data;
  String? message;

  factory UseVoucher.fromJson(Map<String, dynamic> json) => UseVoucher(
        code: json["code"],
        success: json["success"],
        data: UseVoucherData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class UseVoucherData {
  UseVoucherData({
    this.vouchers,
    this.selected,
    this.weight,
    this.subtotal,
    this.total,
    this.ongkir,
    this.ongkirDiscount,
    this.validate,
    this.process,
    // this.selectedDetail,
    this.error,
  });

  List<VoucherUsed>? vouchers;
  List<SelectedVoucher>? selected;
  int? weight;
  int? subtotal;
  int? total;
  int? ongkir;
  int? ongkirDiscount;
  String? validate;
  String? process;
  // SelectedVoucher selectedDetail;
  dynamic error;

  factory UseVoucherData.fromJson(Map<String, dynamic> json) => UseVoucherData(
        vouchers: List<VoucherUsed>.from(
            json["vouchers"].map((x) => VoucherUsed.fromJson(x))),
        selected: List<SelectedVoucher>.from(json["selected"].map((x) => x)),
        weight: json["weight"],
        subtotal: json["subtotal"],
        total: json["total"],
        ongkir: json["ongkir"],
        ongkirDiscount: json["ongkirDiscount"],
        validate: json["validate"],
        process: json["process"],
        // selectedDetail: SelectedVoucher.fromJson(json["selected_detail"]),
        error: json["error"],
      );

  Map<String, dynamic> toJson() => {
        "vouchers": List<dynamic>.from(vouchers!.map((x) => x.toJson())),
        "selected": List<dynamic>.from(selected!.map((x) => x)),
        "weight": weight,
        "subtotal": subtotal,
        "total": total,
        "ongkir": ongkir,
        "ongkirDiscount": ongkirDiscount,
        "validate": validate,
        "process": process,
        // "selected_detail": selectedDetail.toJson(),
        "error": error,
      };
}

class SelectedVoucher {
  SelectedVoucher({
    this.label,
    this.amount,
    this.subtotal,
    this.cartId,
    this.voucherId,
  });

  String? label;
  int? amount;
  int? subtotal;
  int? cartId;
  int? voucherId;

  factory SelectedVoucher.fromJson(Map<String, dynamic> json) =>
      SelectedVoucher(
        label: json["label"],
        amount: json["amount"],
        subtotal: json["subtotal"],
        cartId: json["cart_id"] == null ? null : json["cart_id"],
        voucherId: json["voucher_id"],
      );

  Map<String, dynamic> toJson() => {
        "label": label,
        "amount": amount,
        "subtotal": subtotal,
        "cart_id": cartId,
        "voucher_id": voucherId,
      };
}

class VoucherUsed {
  VoucherUsed({
    this.cartId,
    this.voucherId,
    this.expired,
    this.voucherLabel,
    this.voucherName,
    this.selected,
    this.cartIdSelected,
  });

  int? cartId;
  int? voucherId;
  String? expired;
  String? voucherLabel;
  dynamic voucherName;
  bool? selected;
  dynamic cartIdSelected;

  factory VoucherUsed.fromJson(Map<String, dynamic> json) => VoucherUsed(
        cartId: json["cart_id"] == null ? null : json["cart_id"],
        voucherId: json["voucher_id"],
        expired: json["expired"],
        voucherLabel: json["voucher_label"],
        voucherName: json["voucher_name"],
        selected: json["selected"],
        cartIdSelected: json["cart_id_selected"],
      );

  Map<String, dynamic> toJson() => {
        "cart_id": cartId,
        "voucher_id": voucherId,
        "expired": expired,
        "voucher_label": voucherLabel,
        "voucher_name": voucherName,
        "selected": selected,
        "cart_id_selected": cartIdSelected,
      };
}

class voucherMP {
  List<Status>? status;
  int? message;

  voucherMP({this.status, this.message});

  voucherMP.fromJson(Map<String, dynamic> json) {
    if (json['status'] != null) {
      status = <Status>[];
      json['status'].forEach((v) {
        status!.add(new Status.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.status != null) {
      data['status'] = this.status!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class Status {
  int? id;
  String? voucherCode;
  String? voucherDesc;
  String? voucherMarketplace;
  String? voucherType;
  int? voucherAmount;
  String? expiredDate;
  String? isActive;
  String? createdAt;
  String? updatedAt;

  Status(
      {this.id,
      this.voucherCode,
      this.voucherDesc,
      this.voucherMarketplace,
      this.voucherType,
      this.voucherAmount,
      this.expiredDate,
      this.isActive,
      this.createdAt,
      this.updatedAt});

  Status.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    voucherCode = json['voucher_code'];
    voucherDesc = json['voucher_desc'];
    voucherMarketplace = json['voucher_marketplace'];
    voucherType = json['voucher_type'];
    voucherAmount = json['voucher_amount'];
    expiredDate = json['expired_date'];
    isActive = json['is_active'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['voucher_code'] = this.voucherCode;
    data['voucher_desc'] = this.voucherDesc;
    data['voucher_marketplace'] = this.voucherMarketplace;
    data['voucher_type'] = this.voucherType;
    data['voucher_amount'] = this.voucherAmount;
    data['expired_date'] = this.expiredDate;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
