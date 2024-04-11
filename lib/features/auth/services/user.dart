import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:travelers_companion/features/auth/model/user_req.dart';
import 'package:travelers_companion/global/services/api.dart';

import '../model/token_res.dart';

class UserService extends ApiService {
  Future<TokenResponse> loginWithEmail(EmailLoginRequest req) async {
    final url = "$host/users/login";

    var response = await http
        .post(Uri.parse(url),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(req.toJson()))
        .timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print("login successfully.");
      final Map<String, dynamic> json = jsonDecode(response.body);
      TokenResponse tokenResponse = TokenResponse.fromJson(json);
      return tokenResponse;
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('login failed');
    }
  }

  Future<bool> checkTokenValid(String token) async {
    final url = "$host/users/me";

    var response = await http.get(Uri.parse(url), headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    }).timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print("user logined");
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());

      return true;
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('user no valid');
    }

    return false;
  }

  Future<void> logout(String token) async {
    final url = "$host/users/logout";

    var response = await http.get(Uri.parse(url), headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token'
    }).timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print("user logout");
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
    } else {
      print('response body --- ' + response.statusCode.toString());
      throw Exception('user no valid');
    }
  }
}
