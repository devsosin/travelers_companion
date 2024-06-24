import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'package:travelers_companion/global/services/api.dart';

import '../model/location_req.dart';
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

  final Map<String, int> locationIdx = {
    'route': 0,
    'neighborhood': 1,
    'locality': 2,
    'administrative_area_level_2': 3,
    'administrative_area_level_1': 4, // state (tokyo)
    'country': 5, // country
  };

  Future<List<String>?> getAddressFromLatLng(double lat, double lng) async {
    String mapApiKey = 'YOUR-API-KEY-HERE';
    String host = 'https://maps.google.com/maps/api/geocode/json';
    String lang = Platform.localeName.split('_')[0];
    final url =
        '$host?key=$mapApiKey&language=$lang&latlng=$lat,$lng'; // ko, en
    // api로 넣기
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      List result = data['results'];
      print('>>> location result length: ${result.length}');
      for (var element in result) {
        print('>>> location result ${element.toString()}');
      }

      List addressComponents = data["results"]![1]["address_components"];

      // city state country -> 세부 플래너에서 사용할 것이 무엇인지
      // this.route, this.neighborhood, this.village, this.city,
      // this.state, this.country
      final List<String> locationInfo = List.generate(6, (_) => '').toList();

      for (var item in addressComponents) {
        locationIdx.containsKey(item['types'][0])
            ? locationInfo[locationIdx[item['types'][0]]!] =
                item['long_name'].trim()
            : null;
      }
      return locationInfo;
    }
    return null;
  }
}
