import 'dart:convert';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:connectivity/connectivity.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime_type/mime_type.dart';
import 'package:testingappxpanca/api/url.dart';
import 'package:testingappxpanca/config/helper.dart';
import 'package:testingappxpanca/model/user.dart';
import 'package:testingappxpanca/static/static-key.dart';

class Api {
  _checkNetwork() async {
    return await (Connectivity().checkConnectivity());
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    String? userModelString = prefs.getString('userModel');

    if (userModelString != null && userModelString != "") {
      UserModel userModel = UserModel.fromJson(json.decode(userModelString));
      return userModel.data?.token;
    }
    return "";
  }

  final BaseOptions options = new BaseOptions(
      baseUrl: BASE_URL,
      connectTimeout: Duration(seconds: 30000),
      responseType: ResponseType.json,
      receiveTimeout: Duration(seconds: 30000),
      headers: {"Content-Type": "application/json", "package": "$package"});

  Future<dynamic> postData({
    required String endpoint,
    required dynamic payload,
    String? customUrlApi,
  }) async {
    var _net = await _checkNetwork();
    try {
      var _res = await Dio(options).post("$endpoint", data: payload);
      if (_res.statusCode == 200) {
        return _res.data;
      } else {
        return _res.data;
      }
    } on DioError catch (e) {
      if (e.type == DioErrorType.connectionTimeout) {
        throw "Connection was timeout";
      } else if (e.type == DioErrorType.badResponse) {
        if (e.response!.statusCode == 400) {
          throw "${e.response}";
        } else if (e.response!.statusCode == 500) {
          throw "error ${e.response}";
        } else {
          throw "${e.response}";
        }
      } else if (_net == ConnectivityResult.none) {
        throw "Please check your internet connection";
      }
    }
  }

  Future<dynamic> getData(
    String endPoint, {
    bool showDebug = false,
  }) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = Uri.parse(BASE_URL + endPoint);
    log("\x1B[32m----------\x1B[0m");
    log("GET Data with URL: $url");
    var response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
    );

    if (showDebug) {
      log("\x1B[32m----------\x1B[0m");
      log("request : $url \r\nResponse: ${response.body}");
    }

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      return {
        "code": response.statusCode,
        "message": "error :" + response.statusCode.toString()
      };
    }
  }

  Future<dynamic> postDatas(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.post(
      url, //BASE_URL + endPoint,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
      body: jsonEncode(body),
    );

    log("\x1B[32m----------\x1B[0m");
    log("Post Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> postThread(
    String customUrl, {
    required Map<String, dynamic> body,
    required String imagePath,
    bool showResponse = true,
  }) async {
    var token = await _getToken();
    var url = Uri.parse(customUrl);
    var headers = {
      'Authorization': 'Bearer $token',
      'package': '$package',
      'Content-Type': 'multipart/form-data',
      'Accept': 'multipart/form-data',
    };
    var request = http.MultipartRequest('POST', url);

    if (body.length > 0) {
      request.fields.addAll({
        'title': body['title'],
        'description': body['description'],
        'type': body['type'],
        'user_id': "${body['user_id']}",
        'user_name': body['user_name'],
        'product': body['product']
      });
    }

    if (imagePath != "") {
      String? mimeType = mime(imagePath);
      String? mimee = mimeType?.split('/')[0];
      String? type = mimeType?.split('/')[1];
      request.files.add(await http.MultipartFile.fromPath('image', imagePath,
          contentType: new MediaType(mimee!, type!)));
    } else {
      request.fields.addAll({
        'image': '',
      });
    }
    request.headers.addAll(headers);

    http.StreamedResponse req = await request.send();
    log("\x1B[32m----------\x1B[0m");
    log("Post Data with URL: $url");
    log("Body: ${json.encode(body)}");
    var response = await http.Response.fromStream(req);
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> postThreadNew(
    String customUrl, {
    required Map<String, dynamic> body,
    bool showResponse = true,
  }) async {
    var token = await _getToken();
    var url = Uri.parse(customUrl);
    var headers = {
      'Authorization': 'Bearer $token',
      'package': '$package',
      'Content-Type': 'multipart/form-data',
      'Accept': 'multipart/form-data',
    };
    var request = http.MultipartRequest('POST', url);

    request.fields.addAll({
      'title': body['title'],
      'description': body['description'],
      'type': body['type'],
      'user_id': "${body['user_id']}",
      'user_name': body['user_name'],
      'product': body['product'],
      'jumlah_image': body['jumlah_image'],
      'flag_video': body['video'],
      'aspectRatio': body['aspectRatio']
    });

    if (body['video'] != "") {
      String? mimeType = mime(body['video']);
      String? mimee = mimeType?.split('/')[0];
      String? type = mimeType?.split('/')[1];
      request.files.add(await http.MultipartFile.fromPath('file', body['video'],
          contentType: new MediaType(mimee!, type!)));
    } else if (body['image'] != "") {
      for (var file in body['image']) {
        String? mimeType = mime(file);
        String mimee = mimeType!.split('/')[0];
        String type = mimeType.split('/')[1];

        final multipartFile = await http.MultipartFile.fromPath('file', file,
            contentType: new MediaType(mimee, type));

        request.files.add(multipartFile);
      }
    } else {
      request.fields.addAll({
        'file': '',
      });
    }

    // Include individual tags in the request
    if (body.containsKey('individualTags') && body['individualTags'] is List) {
      List<Map<String, dynamic>> individualTags =
          List<Map<String, dynamic>>.from(body['individualTags']);

      // Iterate through individualTags and add each tag as a separate field
      for (var i = 0; i < individualTags.length; i++) {
        Map<String, dynamic> tag = individualTags[i];

        request.fields['tag_name_$i'] = tag['tagName'];
        request.fields['image_path_$i'] = tag['image'];
        request.fields['product_id_$i'] = tag['productId'];
        request.fields['tag_position_x_$i'] = tag['tagPositionX'].toString();
        request.fields['tag_position_y_$i'] = tag['tagPositionY'].toString();
      }
    }

    request.headers.addAll(headers);
    log(request.toString());

    http.StreamedResponse req = await request.send();
    log("\x1B[32m----------\x1B[0m");
    log("Post Data with URL: $url");
    log("Body: ${json.encode(body)}");

    var response = await http.Response.fromStream(req);

    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String message = responseBody["message"];
      int statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> putThreadNew(
    String customUrl, {
    required Map<String, dynamic> body,
    // required String imagePath,
    // bool isNetworkImage = false,
    bool isDeleteVideo = false,
    bool isDeleteImage = false,
    bool showResponse = true,
  }) async {
    var token = await _getToken();
    var url = Uri.parse(customUrl);
    var headers = {
      'Authorization': 'Bearer $token',
      'package': '$package',
      'Content-Type': 'multipart/form-data',
      'Accept': 'multipart/form-data',
    };
    var request = http.MultipartRequest('PUT', url);

    request.fields.addAll({
      'title': body['title'],
      'description': body['description'],
      'type': body['type'],
      'user_id': "${body['user_id']}",
      'user_name': body['user_name'],
      'product': body['product'],
      'jumlah_image': body['jumlah_image'],
      'flag_video': body['video'],
      'aspectRatio': body['aspectRatio']
    });

    if (isDeleteVideo) {
      request.fields.addAll({'videoD': 'delete'});
    } else {
      request.fields.addAll({'videoD': 'keep'});
    }

    if (isDeleteImage) {
      request.fields.addAll({'imageD': 'delete'});
    } else {
      request.fields.addAll({'imageD': 'keep'});
    }

    // if (body['image'] != "") {
    //   for (var file in body['image']) {
    //     String? mimeType = mime(file);
    //     String mimee = mimeType!.split('/')[0];
    //     String type = mimeType.split('/')[1];

    //     final multipartFile = await http.MultipartFile.fromPath('image', file,
    //         contentType: new MediaType(mimee, type));

    //     request.files.add(multipartFile);

    //     log("Add Image to update");
    //   }
    // } else {
    //   request.fields.addAll({
    //     'image': '',
    //   });
    // }

    if (body['video'] != "") {
      String? mimeType = mime(body['video']);
      String? mimee = mimeType?.split('/')[0];
      String? type = mimeType?.split('/')[1];
      request.files.add(await http.MultipartFile.fromPath('file', body['video'],
          contentType: new MediaType(mimee!, type!)));
    } else if (body['image'] != "") {
      for (var file in body['image']) {
        String? mimeType = mime(file);
        String mimee = mimeType!.split('/')[0];
        String type = mimeType.split('/')[1];

        final multipartFile = await http.MultipartFile.fromPath('file', file,
            contentType: new MediaType(mimee, type));

        request.files.add(multipartFile);
      }
    } else {
      request.fields.addAll({
        'file': '',
      });
    }

    // Include individual tags in the request
    if (body.containsKey('individualTags') && body['individualTags'] is List) {
      List<Map<String, dynamic>> individualTags =
          List<Map<String, dynamic>>.from(body['individualTags']);

      // Iterate through individualTags and add each tag as a separate field
      for (var i = 0; i < individualTags.length; i++) {
        Map<String, dynamic> tag = individualTags[i];

        request.fields['tag_name_$i'] = tag['tagName'];
        request.fields['image_path_$i'] = tag['image'];
        request.fields['product_id_$i'] = tag['productId'];
        request.fields['tag_position_x_$i'] = tag['tagPositionX'].toString();
        request.fields['tag_position_y_$i'] = tag['tagPositionY'].toString();
      }
    }

    request.headers.addAll(headers);

    http.StreamedResponse req = await request.send();
    log("\x1B[32m----------\x1B[0m");
    log("Put Data with URL: $url");
    log("Body: ${json.encode(request.fields)}");
    var response = await http.Response.fromStream(req);
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> putThread(
    String customUrl, {
    required Map<String, dynamic> body,
    required String imagePath,
    bool isNetworkImage = false,
    bool isDeleteImage = false,
    bool showResponse = true,
  }) async {
    var token = await _getToken();
    var url = Uri.parse(customUrl);
    var headers = {
      'Authorization': 'Bearer $token',
      'package': '$package',
      'Content-Type': 'multipart/form-data',
      'Accept': 'multipart/form-data',
    };
    var request = http.MultipartRequest('PUT', url);

    request.fields.addAll({
      'title': body['title'],
      'description': body['description'],
      'type': body['type'],
      'user_id': "${body['user_id']}",
      'user_name': body['user_name'],
      'product': body['product']
    });

    if (isDeleteImage) {
      request.fields.addAll({'imageD': 'delete'});
    }

    if (imagePath != "" && !isNetworkImage) {
      String? mimeType = mime(imagePath);
      String? mimee = mimeType?.split('/')[0];
      String? type = mimeType?.split('/')[1];
      request.files.add(await http.MultipartFile.fromPath('image', imagePath,
          contentType: new MediaType(mimee!, type!)));
      log("Add Image to Post");
    }

    request.headers.addAll(headers);

    http.StreamedResponse req = await request.send();
    log("\x1B[32m----------\x1B[0m");
    log("Put Data with URL: $url");
    log("Body: ${json.encode(request.fields)}");
    var response = await http.Response.fromStream(req);
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> getDatas(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
    );

    log("\x1B[32m----------\x1B[0m");
    log("Get Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

 

  Future<dynamic> putDatas(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.put(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
      body: jsonEncode(body),
    );

    log("\x1B[32m----------\x1B[0m");
    log("Put Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> deleteDatas(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.delete(url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-type': 'application/json',
          'package': '$package',
        },
        body: jsonEncode(body));
    log("\x1B[32m----------\x1B[0m");
    log("Delete Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> patchData(String endPoint, {dynamic body}) async {
    var token = await _getToken();
    var url = Uri.parse(BASE_URL + endPoint);
    var response = await http.patch(url, //BASE_URL + endPoint,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-type': 'application/json',
          'package': '$package',
        },
        body: jsonEncode(body));
    log("\x1B[32m----------\x1B[0m");
    log("Post Data with URL: $url");
    log("Body: ${json.encode(body)}");
    log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> postDatasMaditp(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.post(
      url, //BASE_URL + endPoint,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
      body: jsonEncode(body),
    );

    log("\x1B[32m----------\x1B[0m");
    log("Post Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  Future<dynamic> getDatasMaditp(String endPoint,
      {dynamic body, bool showResponse = true, String? customUrl}) async {
    var token = await _getToken();
    final appVersion = await Helper.getAppVersion();
    var url = customUrl != null
        ? Uri.parse(customUrl)
        : Uri.parse(BASE_URL + endPoint);
    var response = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-type': 'application/json',
        'package': '$package',
        'app_version': '$appVersion',
      },
    );

    log("\x1B[32m----------\x1B[0m");
    log("Get Data with URL: $url");
    log("Body: ${json.encode(body)}");
    if (showResponse) log("Response: ${response.body}");
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else if (response.statusCode == 404) {
      return {"code": 404, "message": "Page not Found (404)"};
    } else if (response.statusCode == 500) {
      return {"code": 500, "message": "Internal Server Error (500)"};
    } else {
      Map<String, dynamic> responseBody = json.decode(response.body);
      String? message = responseBody["message"];
      int? statusCode = response.statusCode;
      return {
        "code": statusCode,
        "message": message,
      };
    }
  }

  
}

class ErrorValue {
  final String message;

  ErrorValue(this.message);

  @override
  String toString() => message;
}
