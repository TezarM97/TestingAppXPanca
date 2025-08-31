import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:testingappxpanca/api/url.dart';
import 'package:testingappxpanca/model/user.dart';
import 'package:testingappxpanca/static/static-key.dart';
import 'package:testingappxpanca/utilities/provider.dart';

class UserController extends ChangeNotifier {
  String? token(context) => USER_CONTROLLER(context).userModel?.data?.token;
  int? custId(context) => USER_CONTROLLER(context).userModel?.data?.customerId;
  String? custCode(context) =>
      USER_CONTROLLER(context).userModel?.data?.customerCode;
  int? addressId(context) =>
      USER_CONTROLLER(context).userModel?.data?.primaryAddress;

  UserModel? userModel;
  UserData? userData;
  
  void setUserModel(UserModel data) async {
    userModel = data;
    userData = userModel?.data;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'userData',
        json.encode({
          'customer_code': userData?.customerCode,
          'status': userData?.status,
          'member_type': userData?.memberType,
          'referal_code': userData?.referalCode,
          'customer_id': userData?.customerId,
          'customer_type': userData?.customerType,
          'primary_address': userData?.primaryAddress,
          'token': userData?.token,
          'is_karyawan': userData?.isKaryawan,
          'nik': userData?.nik
        }));

    await prefs.setString(
        'userModel',
        json.encode({
          'code': userModel?.code,
          'success': userModel?.success,
          'data': userModel?.data,
          'message': userModel?.message,
        }));
    notifyListeners();
  }
}