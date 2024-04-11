import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:travelers_companion/features/map/model/location_req.dart';

import 'package:travelers_companion/global/services/api.dart';

import '../model/location_res.dart';

class LocationService extends ApiService {
  Future<LocationResponse> createLocation(
      LocationCreateReq req, String token) async {
    final url = "$host/locations";

    var response = await http
        .post(Uri.parse(url),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token'
            },
            body: jsonEncode(req.toJson()))
        .timeout(Duration(seconds: 5));

    if (response.statusCode == 201) {
      print("location created");
      // gallery res
      final Map<String, dynamic> json = jsonDecode(response.body);
      print(json.toString());
      return LocationResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('create location failed');
    }
  }
}
