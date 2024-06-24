import 'dart:convert';

import 'package:travelers_companion/global/services/api.dart';

import '../model/theme_res.dart';

class ThemeService extends AuthService {
  Future<ThemeListResponse> getThemes() async {
    var response = await authenticatedGet("/themes");

    if (response.statusCode == 200) {
      String utf8String = utf8.decode(response.bodyBytes);
      final List<dynamic> json = jsonDecode(utf8String);
      return ThemeListResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('get themes failed');
    }
  }

  Future<void> clickThemePlace(String themeId, String placeId) async {
    var response = await authenticatedPut("/themes/$themeId/click/$placeId");

    if (response.statusCode == 200) {
      print("clicked theme place");
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('click theme place failed');
    }
  }
}
