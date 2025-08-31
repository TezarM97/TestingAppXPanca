import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:testingappxpanca/api/api.dart';
import 'package:testingappxpanca/api/url.dart';
import 'package:testingappxpanca/model/category.dart' as cat;
import 'package:testingappxpanca/model/product.dart';
import 'package:testingappxpanca/model/product_detail.dart';
import 'package:testingappxpanca/model/product_variant.dart';
import 'package:testingappxpanca/model/voucher.dart';
import 'package:testingappxpanca/static/static-key.dart';
import 'package:testingappxpanca/utilities/provider.dart';


class ProductController extends ChangeNotifier {
  bool _isDiscountMitra = false;

  bool get isDiscountMitra => _isDiscountMitra;
  List<String> imgDetail = [];

  List<ProductData> products = [];
  List<Principal> principals = [];
  ProductData? productdata;
  ProductsData? productdatas;
  int priceMin = 22000;
  int priceMax = 9500000;
  int currentPage = 1;

  MaxPage? maxPage;
  MaxPageWish? maxPageWL;
  int? maksPage;
  String? linkImgDefault = "";

  String? namaProduct = "";
  String? namaWishlist = "";

  int _tabIndex = 0;

  int get tabIndex => _tabIndex;
  String? token(context) => USER_CONTROLLER(context).userModel?.data?.token;


  set tabIndex(int tabIndex) {
    _tabIndex = tabIndex;
    notifyListeners();
  }

  
  void clearResult(String args) {
    if (args == 'Product') {
      namaProduct = '';
      products = [];
    } else if (args == 'Wishlist') {
      namaWishlist = '';
      // productWishlist = [];
    }
    notifyListeners();
  }

  void clearProducts() {
    products = [];
    currentPage = 1;
    notifyListeners();
  }

  Future<dynamic> getProducts() async {
    var url = Uri.parse(BASE_URL + GETDATAALL);
    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var decoded = json.decode(response.body);

        // here "data" is a List
        List<dynamic> dataJson = decoded['data'];
        print(decoded['data']);

        // convert each item to ProductData
        products = dataJson.map((e) => ProductData.fromJson(e)).toList();

        print(products); // debug print

        notifyListeners();
      } else if (response.statusCode == 400) {
        var _data = json.decode(response.body);
        var msg = _data['message'] + " code: ${response.statusCode}";
        throw msg;
      } else if (response.statusCode == 500) {
        throw "Internal Server Error. code: ${response.statusCode}";
      } else {
        throw "An Error Occured, Please Try Again Later. code: ${response.statusCode}";
      }
    } on SocketException {
      throw 'No Internet connection';
    } on HttpException {
      throw "Couldn't find the page";
    } on FormatException {
      throw "Bad response format";
    } catch (e) {
      throw e.toString();
    }
  }


  Future<dynamic> getProductsById({
    required int? idProd,
  }) async {
    var url = Uri.parse(BASE_URL + GETDATABYID + '/$idProd');
    try {
      var response = await http.get(url);

      if (response.statusCode == 200) {
        var jsonRes = json.decode(response.body);

        var _data = Products.fromJson(jsonRes);

        print(_data.toJson());

        productdatas = _data.data;
        // linkImgDefault = productdatas?.thumbnail ?? [];
        imgDetail = [jsonRes['data']['images'] as String];

        notifyListeners();
      } else if (response.statusCode == 400) {
        var _data = json.decode(response.body);
        print(_data);
        var msg = _data['message'] + " code: ${response.statusCode}";
        throw msg;
      } else if (response.statusCode == 500) {
        throw "Internal Server Error. code: ${response.statusCode}";
      } else {
        throw "An Error Occured, Please Try Again Later. code: ${response.statusCode}";
      }
    } on SocketException {
      throw 'No Internet connection';
    } on HttpException {
      throw "Couldn't find the page";
    } on FormatException {
      throw "Bad response format";
    } catch (e) {
      throw e.toString();
    }
  }


  int removeRangeStart = 10;

  void setRange() {
    removeRangeStart += 10;
    notifyListeners();
  }

  
}
