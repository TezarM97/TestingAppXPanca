import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:testingappxpanca/model/hasil.dart';
import 'config.dart';
class CupertinoHeadUpLoading extends PopupRoute {
  static Future<void> show(BuildContext context) async {
    try {
      if (_currentHud != null) {
        _currentHud.navigator.pop();
      }
      CupertinoHeadUpLoading hud = CupertinoHeadUpLoading();
      _currentHud = hud;
      Navigator.push(context, hud);
    } catch (e) {
      _currentHud = null;
    }
  }

  static Future<void> hide() async {
    try {
      _currentHud.navigator.pop();
      _currentHud = null;
    } catch (e) {
      _currentHud = null;
    }
  }

  static var _currentHud;
  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  Duration get transitionDuration => kThemeAnimationDuration;

  @override
  bool get barrierDismissible => false;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation) {
    return Stack(
      children: <Widget>[
        Container(
          color: Color.fromRGBO(20, 145, 254, 0.498),
        ),
        Center(child: CupertinoActivityIndicator(radius: 20)),
      ],
    );
  }
}
class Helper {
  static Future<String> getAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    return info.version;
  }
  loading({required bool show, required BuildContext context}) {
    return show
        ? CupertinoHeadUpLoading.show(context)
        : CupertinoHeadUpLoading.hide();
  }
  

  Future<HasilString> getDataAPI(String path, {Map<String, dynamic>? param}) async {
    try {
      List<String> listpar = [];  
      var url = Config.ipAddressApi + path + '?' + listpar.join('&');

      var uri = Uri.parse(url);
      var response = await http.get(uri, 
      headers: {
        'Access-Control-Allow-Origin': '*',
      });
      HasilString data = HasilString.fromJson(json.decode(response.body));
      // print(data.data);
      return data;
      return HasilString(200, "success");

    } catch (e) {
      print(e);
      rethrow;
    }
  }

  dissmissKeyboardEdit({
    required BuildContext context,
  }) {
    FocusScope.of(context).requestFocus(new FocusNode());
  }

}