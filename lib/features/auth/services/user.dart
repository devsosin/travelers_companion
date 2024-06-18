import 'dart:convert';
import 'dart:typed_data';

import 'package:travelers_companion/global/services/api.dart';

class UserService extends AuthService {
  Future<Map<String, dynamic>> checkTokenValid() async {
    var response = await authenticatedGet("/users/me");

    if (response.statusCode == 200) {
      // 서버로부터 받은 데이터가 Latin-1 인코딩이라고 가정
      List<int> bytes = response.bodyBytes;

      String decoded = latin1.decode(bytes);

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
