import 'dart:convert';

import 'package:travelers_companion/features/map/model/pin_req.dart';
import 'package:travelers_companion/features/map/model/pin_res.dart';

import 'package:travelers_companion/global/services/api.dart';

class PinService extends AuthService {
  Future<PinResponse> createPin(PinCreateReq req) async {
    var response = await authenticatedPost("/pins", body: req.toJson());

    if (response.statusCode == 201) {
      print("pin created");
      // pin res
      String utf8String = utf8.decode(response.bodyBytes);
      final Map<String, dynamic> json = jsonDecode(utf8String);
      return PinResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('create pin failed');
    }
  }

  Future<PinListResponse> getPins() async {
    var response = await authenticatedGet("/pins");

    if (response.statusCode == 200) {
      String utf8String = utf8.decode(response.bodyBytes);
      final List<dynamic> json = jsonDecode(utf8String);
      print('>>> get pins $json');
      return PinListResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('get pins failed');
    }
  }

  Future<void> removePin(String pinId) async {
    var response = await authenticatedDelete("/pins/$pinId");

    if (response.statusCode == 200) {
      print("remove pin");
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('remove pin failed');
    }
  }
}
