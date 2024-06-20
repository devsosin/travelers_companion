import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import 'package:travelers_companion/global/modules/token.dart';

class ApiService {
  final String _host = dotenv.env['API_HOST']!;
  String get host => _host;
}

// 인증이 필요한 서비스
class AuthService extends ApiService {
  final SecureTokenStorage _secureTokenStorage = SecureTokenStorage();

  Future<http.Response> _sendRequestWithRetry(http.Request request) async {
    var response = await _sendRequest(request);

    if (response.statusCode == 401) {
      final refreshResponse = await _refreshAccessToken();
      if (refreshResponse.statusCode == 200) {
        final newTokens = jsonDecode(refreshResponse.body);
        _secureTokenStorage.setToken(newTokens['access_token']);
        _secureTokenStorage.setRefreshToken(newTokens['refresh_token']);
        request.headers['Authorization'] =
            "Bearer ${newTokens['access_token']}";
        response = await _sendRequest(request);
      }
    }

    return response;
  }

  Future<void> storeTokens(String accessToken, String refreshToken) async {
    await _secureTokenStorage.setToken(accessToken);
    await _secureTokenStorage.setRefreshToken(refreshToken);
  }

  Future<void> loginWithEmail(String username, String password) async {
    final url = "$host/users/login";

    var response = await http
        .post(Uri.parse(url),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': username,
              'password': password,
            }))
        .timeout(Duration(seconds: 5));

    if (response.statusCode == 200) {
      print("login successfully.");
      final data = jsonDecode(response.body);
      String? _accessToken = data['access_token'];
      String? _refreshToken = data['refresh_token'];
      await storeTokens(_accessToken!, _refreshToken!);
    } else {
      print('response --- ${response.statusCode}');
      throw Exception('login failed');
    }
  }

  Future<http.Response> _sendRequest(http.Request request) async {
    String? accessToken = await _secureTokenStorage.getToken();
    if (accessToken == null) {
      throw Exception('user not logiend');
    }
    request.headers['Authorization'] = 'Bearer $accessToken';
    request.headers['Content-Type'] = 'application/json';
    final streamedResponse = await request.send();
    return await http.Response.fromStream(streamedResponse)
        .timeout(Duration(seconds: 5));
  }

  Future<http.Response> _refreshAccessToken() async {
    String? refreshToken = await _secureTokenStorage.getRefreshToken();
    // 주기적 재발급 (refresh도 같이)
    final refreshRequest =
        http.Request('POST', Uri.parse('$host/users/refresh'))
          ..headers['refreshToken'] = refreshToken ?? '';
    final streamedResponse = await refreshRequest.send();
    return await http.Response.fromStream(streamedResponse);
  }

  Future<void> logout() async {
    var response = await authenticatedGet("/users/logout");

    if (response.statusCode == 200) {
      // final Map<String, dynamic> json = jsonDecode(response.body);
      await _secureTokenStorage.removeTokens();
    } else {
      print('response body --- ${response.statusCode.toString()}');
      throw Exception('user no valid');
    }
  }

  Future<http.Response> authenticatedGet(String path) async {
    final request = http.Request('GET', Uri.parse('$host$path'));
    return await _sendRequestWithRetry(request);
  }

  Future<http.Response> authenticatedPost(String path, {Object? body}) async {
    final request = http.Request('POST', Uri.parse('$host$path'))
      ..body = jsonEncode(body);
    return await _sendRequestWithRetry(request);
  }

  Future<http.Response> authenticatedPut(String path, {Object? body}) async {
    final request = http.Request('PUT', Uri.parse('$host$path'))
      ..body = jsonEncode(body);
    return await _sendRequestWithRetry(request);
  }

  Future<http.Response> authenticatedDelete(String path, {Object? body}) async {
    final request = http.Request('DELETE', Uri.parse('$host$path'))
      ..body = jsonEncode(body);
    return await _sendRequestWithRetry(request);
  }
}
