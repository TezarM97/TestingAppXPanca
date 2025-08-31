// CUSTOMER DETAIL

class CustomerDetail {
  CustomerDetail({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  CustomerDetailData? data;
  String? message;

  factory CustomerDetail.fromJson(Map<String, dynamic> json) => CustomerDetail(
        code: json["code"],
        success: json["success"],
        data: CustomerDetailData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class CustomerDetailData {
  CustomerDetailData({
    this.customerId,
    this.code,
    this.name,
    this.nameKtp,
    this.storeName,
    this.resellerId,
    this.referalId,
    this.managerId,
    this.memberType,
    this.isGepd,
    this.placeBirth,
    this.birthdate,
    this.primaryAddress,
    this.codeCustomer,
    this.gender,
    this.npwp,
    this.ktp,
    this.email,
    this.phone,
    this.whatsappNumber,
    this.status,
    this.phoneStatus,
    this.domicileAddress,
    this.domicileSubdistrictId,
    this.domicileCityId,
    this.provinceName,
    this.cityName,
    this.subdistrictName,
    this.postalCode,
    this.domicileProvinceId,
    this.waStatus,
    this.image,
    this.recruiterId,
    this.memberStatus,
    this.recruiterName,
    this.isPin,
    this.tsUsername,
    this.verified,
    this.isBroadcasterLive,
    this.nik,
    this.isShowLandingPage,
    this.resellerName,
    this.isShowRealisasiPaylaterBo,
    this.isShowFilterPaylater,
  });

  int? customerId;
  String? code;
  String? name;
  String? nameKtp;
  String? storeName;
  String? resellerId;
  String? referalId;
  String? managerId;
  int? memberType;
  int? isGepd;
  String? placeBirth;
  DateTime? birthdate;
  int? primaryAddress;
  String? codeCustomer;
  String? gender;
  String? npwp;
  String? ktp;
  String? email;
  String? phone;
  String? whatsappNumber;
  int? status;
  int? phoneStatus;
  String? domicileAddress;
  int? domicileSubdistrictId;
  int? domicileCityId;
  String? provinceName;
  String? cityName;
  String? subdistrictName;
  int? postalCode;
  int? domicileProvinceId;
  int? waStatus;
  String? image;
  String? recruiterId;
  String? memberStatus;
  String? recruiterName;
  int? isPin;
  String? tsUsername;
  String? verified;
  int? isBroadcasterLive;
  String? nik;
  bool? isShowLandingPage;
  String? resellerName;
  bool? isShowRealisasiPaylaterBo;
  bool? isShowFilterPaylater;

  factory CustomerDetailData.fromJson(Map<String, dynamic> json) {
    return CustomerDetailData(
      customerId: json["customer_id"],
      code: json["code"],
      name: json["name"],
      nameKtp: json["nama_ktp"],
      storeName: json["store_name"],
      resellerId: json["reseller_id"],
      referalId: json["referal_id"],
      managerId: json["manager_id"],
      memberType: json["member_type"],
      isGepd: json["is_gepd"],
      placeBirth: json["place_birth"],
      birthdate: DateTime.parse(json["birthdate"]),
      primaryAddress: json["primary_address"],
      codeCustomer: json["code_customer"],
      gender: json["gender"],
      npwp: json["npwp"],
      ktp: json["ktp"],
      email: json["email"],
      phone: json["phone"],
      whatsappNumber: json["whatsapp_number"],
      status: json["status"],
      phoneStatus: json["phone_status"],
      domicileAddress: json["domicile_address"],
      domicileSubdistrictId: json["domicile_subdistrict_id"],
      domicileCityId: json["domicile_city_id"],
      provinceName: json["province_name"],
      cityName: json["city_name"],
      subdistrictName: json["subdistrict_name"],
      postalCode: json["postal_code"],
      domicileProvinceId: json["domicile_province_id"],
      waStatus: json["wa_status"],
      image: json["image"],
      recruiterId: json["recruiter_id"],
      memberStatus: json["member_status"],
      recruiterName: json["recruiter_name"],
      isPin: json["is_pin"],
      tsUsername: json["ts_username"],
      verified: json["verified"],
      isBroadcasterLive: json["is_broadcaster_live"],
      nik: json["nik"],
      isShowLandingPage: json["is_show_landing_page"] ?? false,
      resellerName: json["reseller_name"],
      isShowRealisasiPaylaterBo: json["is_show_realisasi_paylater_bo"] ?? false,
      isShowFilterPaylater: json["is_show_filter_paylater"] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        "customer_id": customerId,
        "code": code,
        "name": name,
        "nama_ktp": nameKtp,
        "store_name": storeName,
        "reseller_id": resellerId,
        "referal_id": referalId,
        "manager_id": managerId,
        "member_type": memberType,
        "is_gepd": isGepd,
        "place_birth": placeBirth,
        "birthdate":
            "${birthdate!.year.toString().padLeft(4, '0')}-${birthdate!.month.toString().padLeft(2, '0')}-${birthdate!.day.toString().padLeft(2, '0')}",
        "primary_address": primaryAddress,
        "code_customer": codeCustomer,
        "gender": gender,
        "npwp": npwp,
        "ktp": ktp,
        "email": email,
        "phone": phone,
        "whatsapp_number": whatsappNumber,
        "status": status,
        "phone_status": phoneStatus,
        "domicile_address": domicileAddress,
        "domicile_subdistrict_id": domicileSubdistrictId,
        "domicile_city_id": domicileCityId,
        "province_name": provinceName,
        "city_name": cityName,
        "subdistrict_name": subdistrictName,
        "postal_code": postalCode,
        "domicile_province_id": domicileProvinceId,
        "wa_status": waStatus,
        "image": image,
        "recruiter_id": recruiterId,
        "member_status": memberStatus,
        "recruiter_name": recruiterName,
        "is_pin": isPin,
        "ts_username": tsUsername,
        "verified": verified,
        "is_broadcaster_live": isBroadcasterLive,
        "nik": nik,
        "is_show_landing_page": isShowLandingPage ?? false,
        "reseller_name": resellerName,
        "is_show_realisasi_paylater_bo": isShowRealisasiPaylaterBo ?? false,
        "is_show_filter_paylater": isShowFilterPaylater ?? false,
      };
}

// class CustomerDetail {
//   CustomerDetail({
//     this.code,
//     this.success,
//     this.data,
//     this.message,
//   });

//   int? code;
//   int? success;
//   CustomerDetailData data;
//   String? message;

//   factory CustomerDetail.fromJson(Map<String, dynamic> json) => CustomerDetail(
//         code: json["code"],
//         success: json["success"],
//         data: CustomerDetailData.fromJson(json["data"]),
//         message: json["message"],
//       );

//   Map<String, dynamic> toJson() => {
//         "code": code,
//         "success": success,
//         "data": data.toJson(),
//         "message": message,
//       };
// }

// class CustomerDetailData {
//   CustomerDetailData({
//     this.customerId,
//     this.code,
//     this.name,
//     this.storeName,
//     this.referalId,
//     this.managerId,
//     this.placeBirth,
//     this.birthdate,
//     this.primaryAddress,
//     this.codeCustomer,
//     this.gender,
//     this.npwp,
//     this.ktp,
//     this.email,
//     this.phone,
//     this.whatsappNumber,
//     this.memberType,
//     this.status,
//     this.phoneStatus,
//     this.domicileAddress,
//     this.domicileSubdistrictId,
//     this.cityName,
//     this.subdistrictName,
//     this.provinceName,
//     this.postalCode,
//     this.domicileCityId,
//     this.domicileProvinceId,
//     this.waStatus,
//     this.image,
//   });

//   int? customerId;
//   String? code;
//   String? name;
//   String? storeName;
//   String? referalId;
//   String? managerId;
//   String? placeBirth;
//   DateTime? birthdate;
//   int? primaryAddress;
//   String? codeCustomer;
//   String? gender;
//   // dynamic npwp;
//   String? npwp;
//   String? ktp;
//   String? email;
//   String? phone;
//   String? whatsappNumber;
//   int? memberType;
//   int? status;
//   int? phoneStatus;
//   String? domicileAddress;
//   int? domicileSubdistrictId;
//   String? cityName;
//   String? subdistrictName;
//   String? provinceName;
//   int? postalCode;
//   int? domicileCityId;
//   int? domicileProvinceId;
//   int? waStatus;
//   String? image;

//   factory CustomerDetailData.fromJson(Map<String, dynamic> json) =>
//       CustomerDetailData(
//         customerId: json["customer_id"] == null ? null : json["customer_id"],
//         code: json["code"] == null ? null : json["code"],
//         name: json["name"] == null ? null : json["name"],
//         storeName: json["store_name"] == null ? null : json["store_name"],
//         referalId: json["referal_id"] == null ? null : json["referal_id"],
//         managerId: json["manager_id"] == null ? null : json["manager_id"],
//         placeBirth: json["place_birth"] == null ? null : json["place_birth"],
//         birthdate: json["birthdate"] == null
//             ? null
//             : DateTime.parse(json["birthdate"]),
//         primaryAddress:
//             json["primary_address"] == null ? null : json["primary_address"],
//         codeCustomer:
//             json["code_customer"] == null ? null : json["code_customer"],
//         gender: json["gender"] == null ? null : json["gender"],
//         npwp: json["npwp"] == null ? null : json["npwp"],
//         ktp: json["ktp"] == null ? null : json["ktp"],
//         email: json["email"] == null ? null : json["email"],
//         phone: json["phone"] == null ? null : json["phone"],
//         whatsappNumber:
//             json["whatsapp_number"] == null ? null : json["whatsapp_number"],
//         memberType: json["member_type"] == null ? null : json["member_type"],
//         status: json["status"] == null ? null : json["status"],
//         phoneStatus: json["phone_status"] == null ? null : json["phone_status"],
//         domicileAddress:
//             json["domicile_address"] == null ? null : json["domicile_address"],
//         domicileSubdistrictId: json["domicile_subdistrict_id"] == null
//             ? null
//             : json["domicile_subdistrict_id"],
//         cityName: json["city_name"] == null ? null : json["city_name"],
//         subdistrictName:
//             json["subdistrict_name"] == null ? null : json["subdistrict_name"],
//         provinceName:
//             json["province_name"] == null ? null : json["province_name"],
//         postalCode: json["postal_code"] == null ? null : json["postal_code"],
//         domicileCityId:
//             json["domicile_city_id"] == null ? null : json["domicile_city_id"],
//         domicileProvinceId: json["domicile_province_id"] == null
//             ? null
//             : json["domicile_province_id"],
//         waStatus: json["wa_status"] == null ? null : json["wa_status"],
//         image: json["image"] == null ? null : json["image"],
//       );

//   Map<String, dynamic> toJson() => {
//         "customer_id": customerId,
//         "code": code,
//         "name": name,
//         "store_name": storeName,
//         "referal_id": referalId,
//         "manager_id": managerId,
//         "place_birth": placeBirth,
//         "birthdate": birthdate.toIso8601String(),
//         "primary_address": primaryAddress,
//         "code_customer": codeCustomer,
//         "gender": gender,
//         "npwp": npwp,
//         "ktp": ktp,
//         "email": email,
//         "phone": phone,
//         "whatsapp_number": whatsappNumber,
//         "member_type": memberType,
//         "status": status,
//         "phone_status": phoneStatus,
//         "domicile_address": domicileAddress,
//         "domicile_subdistrict_id": domicileSubdistrictId,
//         "city_name": cityName,
//         "subdistrict_name": subdistrictName,
//         "province_name": provinceName,
//         "postal_code": postalCode,
//         "domicile_city_id": domicileCityId,
//         "domicile_province_id": domicileProvinceId,
//         "wa_status": waStatus,
//         "image": image,
//       };
// }

// IS OTP
class IsOtp {
  IsOtp({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  IsOtpData? data;
  String? message;

  factory IsOtp.fromJson(Map<String, dynamic> json) => IsOtp(
        code: json["code"],
        success: json["success"],
        data: IsOtpData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class IsOtpData {
  IsOtpData({
    this.error,
    this.obj,
  });

  String? error;
  Obj? obj;

  factory IsOtpData.fromJson(Map<String, dynamic> json) => IsOtpData(
        error: json["error"],
        obj: Obj.fromJson(json["obj"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "obj": obj!.toJson(),
      };
}

class Obj {
  Obj({
    this.date,
    this.time,
    this.type,
    this.msg,
    this.isProcess,
    this.result,
  });

  DateTime? date;
  int? time;
  List<String>? type;
  String? msg;
  String? isProcess;
  bool? result;

  factory Obj.fromJson(Map<String, dynamic> json) => Obj(
        date: DateTime.parse(json["date"]),
        time: json["time"],
        type: List<String>.from(json["type"].map((x) => x)),
        msg: json["msg"],
        isProcess: json["is_process"],
        result: json["result"],
      );

  Map<String, dynamic> toJson() => {
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "time": time,
        "type": List<dynamic>.from(type!.map((x) => x)),
        "msg": msg,
        "is_process": isProcess,
        "result": result,
      };
}

// SEND OTP
class SendOtp {
  SendOtp({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  SendOtpData? data;
  String? message;

  factory SendOtp.fromJson(Map<String, dynamic> json) => SendOtp(
        code: json["code"],
        success: json["success"],
        data: SendOtpData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class SendOtpData {
  SendOtpData({
    this.error,
    this.obj,
  });

  String? error;
  Obj? obj;

  factory SendOtpData.fromJson(Map<String, dynamic> json) => SendOtpData(
        error: json["error"],
        obj: Obj.fromJson(json["obj"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "obj": obj!.toJson(),
      };
}

class ObjSo {
  ObjSo({
    this.date,
    this.time,
    this.type,
    this.msg,
    this.isProcess,
    this.result,
  });

  DateTime? date;
  int? time;
  String? type;
  String? msg;
  String? isProcess;
  bool? result;

  factory ObjSo.fromJson(Map<String, dynamic> json) => ObjSo(
        date: DateTime.parse(json["date"]),
        time: json["time"],
        type: json["type"],
        msg: json["msg"],
        isProcess: json["is_process"],
        result: json["result"],
      );

  Map<String, dynamic> toJson() => {
        "date":
            "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
        "time": time,
        "type": type,
        "msg": msg,
        "is_process": isProcess,
        "result": result,
      };
}

// CHECK OTP
class CheckOtp {
  CheckOtp({
    this.code,
    this.success,
    this.data,
    this.message,
  });

  int? code;
  int? success;
  CheckOtpData? data;
  String? message;

  factory CheckOtp.fromJson(Map<String, dynamic> json) => CheckOtp(
        code: json["code"],
        success: json["success"],
        data: CheckOtpData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "data": data!.toJson(),
        "message": message,
      };
}

class CheckOtpData {
  CheckOtpData({
    this.error,
    this.obj,
  });

  String? error;
  bool? obj;

  factory CheckOtpData.fromJson(Map<String, dynamic> json) => CheckOtpData(
        error: json["error"],
        obj: json["obj"],
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "obj": obj,
      };
}

// LOGIN PAYLOAD MODEL
class LoginPayloadModel {
  String? keyBlank;
  String? email;
  String? password;

  LoginPayloadModel({
    required this.keyBlank,
    required this.email,
    required this.password,
  });

  LoginPayloadModel.fromJson(Map<String, dynamic> json) {
    keyBlank = json['keyBlank'];
    email = json['email'];
    password = json['password'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['keyBlank'] = this.keyBlank;
    data['email'] = this.email;
    data['password'] = this.password;
    return data;
  }
}

// REGISTER PAYLOAD
class RegisterPayloadModel {
  String? keyBlank;
  String? phone;
  String? name;
  String? password;
  String? email;

  RegisterPayloadModel({
    required this.keyBlank,
    required this.phone,
    required this.name,
    required this.password,
    required this.email,
  });

  RegisterPayloadModel.fromJson(Map<String, dynamic> json) {
    keyBlank = json['keyBlank'];
    phone = json['phone'];
    name = json['name'];
    password = json['password'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['keyBlank'] = this.keyBlank;
    data['phone'] = this.phone;
    data['name'] = this.name;
    data['password'] = this.password;
    data['email'] = this.email;
    return data;
  }
}

// REGISTER RES
class RegisterResModel {
  int? code;
  int? success;
  String? data;
  String? message;

  RegisterResModel({this.code, this.success, this.data, this.message});

  RegisterResModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    success = json['success'];
    data = json['data'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['success'] = this.success;
    data['data'] = this.data;
    data['message'] = this.message;
    return data;
  }
}

// USER MODEL
class UserModel {
  int? code;
  int? success;
  UserData? data;
  String? message;

  UserModel({this.code, this.success, this.data, this.message});

  UserModel.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    success = json['success'];
    data = (json['data'] != null && json['data'].runtimeType != String)
        ? new UserData.fromJson(json['data'])
        : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['code'] = this.code;
    data['success'] = this.success;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class UserData {
  String? customerCode;
  int? status;
  int? memberType;
  String? referalCode;
  int? customerId;
  int? customerType;
  int? primaryAddress;
  String? token;
  bool? isKaryawan;
  bool? isPickupInStoreOfficer;
  String? nik;

  UserData(
      {this.customerCode,
      this.status,
      this.memberType,
      this.referalCode,
      this.customerId,
      this.customerType,
      this.primaryAddress,
      this.token,
      this.isKaryawan,
      this.isPickupInStoreOfficer,
      this.nik});

  UserData.fromJson(Map<String, dynamic> json) {
    customerCode = json['customer_code'];
    status = json['status'];
    memberType = json['member_type'];
    referalCode = json['referal_code'];
    customerId = json['customer_id'];
    customerType = json['customer_type'];
    primaryAddress = json['primary_address'];
    token = json['token'];
    isKaryawan = json['is_karyawan'];
    isPickupInStoreOfficer = json['is_pickup_in_store_officer'];
    nik = json['nik'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customer_code'] = this.customerCode;
    data['status'] = this.status;
    data['member_type'] = this.memberType;
    data['referal_code'] = this.referalCode;
    data['customer_id'] = this.customerId;
    data['customer_type'] = this.customerType;
    data['primary_address'] = this.primaryAddress;
    data['token'] = this.token;
    data['is_karyawan'] = this.isKaryawan;
    data['is_pickup_in_store_officer'] = this.isPickupInStoreOfficer;
    data['nik'] = this.nik;
    return data;
  }
}

class SocialProfile {
  SocialProfile({this.jumlahFollowers, this.jumlahFollowing, this.isFollowing});

  int? jumlahFollowers;
  int? jumlahFollowing;
  bool? isFollowing;

  factory SocialProfile.fromJson(Map<String, dynamic> json) {
    return SocialProfile(
      jumlahFollowers: json["data_followers"]["count"],
      jumlahFollowing: json["data_following"]["count"],
      isFollowing: json["is_following"],
    );
  }

  Map<String, dynamic> toJson() => {
        "jumlahFollowers": jumlahFollowers,
        "jumlahFollowing": jumlahFollowing,
        "is_following": isFollowing
      };
}
