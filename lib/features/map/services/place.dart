import 'dart:convert';

import '../model/place_res.dart';
import 'package:travelers_companion/global/services/api.dart';

class PlaceService extends AuthService {
  Future<PlaceListResponse> getPlaces() async {
    var response = await authenticatedGet("/places");

    if (response.statusCode == 200) {
      String utf8String = utf8.decode(response.bodyBytes);
      final List<dynamic> json = jsonDecode(utf8String);
      // print('>>> get places $json');
      return PlaceListResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('get places failed');
    }
  }

  Future<void> clickPlace(String placeId) async {
    var response = await authenticatedPut("/places/$placeId");

    if (response.statusCode == 200) {
      print("clicked place");
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('remove pin failed');
    }
  }
}
