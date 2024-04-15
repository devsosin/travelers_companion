import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:travelers_companion/global/services/api.dart';

import '../model/email_signup_req.dart';
import '../model/user_res.dart';

class EmailSignupService extends ApiService {
  Future<UserResponse> saveUser(EmailSignupReq user) async {
    // 여기에 데이터베이스에 저장하는 로직을 구현합니다.
    final url = "$host/users/register";

    var response = await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(user.toJson()));

    if (response.statusCode == 201) {
      print("User created successfully.");
      final Map<String, dynamic> json = jsonDecode(response.body);
      // JSON 데이터를 UserResponse 객체로 변환
      return UserResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      throw Exception('Failed to create user');
    }
  }
}
