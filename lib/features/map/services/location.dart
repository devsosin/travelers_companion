import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:travelers_companion/features/map/model/location_req.dart';

import 'package:travelers_companion/global/services/api.dart';

import '../model/location_res.dart';

class LocationService extends AuthService {
  Future<LocationResponse> createLocation(
    LocationCreateReq req,
  ) async {
    var response = await authenticatedPost("/locations", body: req.toJson());

    if (response.statusCode == 201) {
      print("location created");

      String utf8String = utf8.decode(response.bodyBytes);
      final Map<String, dynamic> json = jsonDecode(utf8String);
      print(json.toString());
      return LocationResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('create location failed');
    }
  }
}
