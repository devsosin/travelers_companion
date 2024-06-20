import 'dart:convert';

import 'package:travelers_companion/global/services/api.dart';

class UserService extends AuthService {
  // signup

  Future<Map<String, dynamic>> checkTokenValid() async {
    var response = await authenticatedGet("/users/me");

    if (response.statusCode == 200) {
      // UTF-8로 변환
      String utf8String = utf8.decode(response.bodyBytes);
      print("user logined");
      return jsonDecode(utf8String);
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('user no valid');
    }
  }
}
