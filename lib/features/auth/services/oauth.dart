import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:travelers_companion/global/services/api.dart';

import '../model/user_req.dart';

class OauthLoginService extends AuthService {
  Future<void> login(OauthLoginReq user) async {
    final url = "$host/users/login/oauth";

    print('>>>로그인 요청 ${user.toJson()}');

    var response = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()));

    if (response.statusCode == 200) {
      print("Login successfully.");
      final data = jsonDecode(response.body);
      String? _accessToken = data['access_token'];
      String? _refreshToken = data['refresh_token'];
      await storeTokens(_accessToken!, _refreshToken!);
      return;
    } else {
      print('response body --- ${response.body}');
      throw Exception('Failed to create user');
    }
  }
}
