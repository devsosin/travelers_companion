import 'dart:convert';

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
      return LocationResponse.fromJson(json);
    } else {
      print('response body --- ${response.statusCode}');
      print('response body --- ${response.body}');
      throw Exception('create location failed');
    }
  }

  final Map<String, int> locationIdx = {
    // 'route': 0,
    // 'neighborhood': 1,
    'locality': 0, // city
    // 'administrative_area_level_2': 3,
    'administrative_area_level_1': 1, // state (tokyo)
    'country': 2, // country
  };

  Future<List<String>?> getAddressFromLatLng(double lat, double lng) async {
    String mapApiKey = 'YOUR-API-KEY-HERE';
    String host = 'https://maps.google.com/maps/api/geocode/json';

    final url = '$host?key=$mapApiKey&language=en&latlng=$lat,$lng'; // ko, en
    // api로 넣기
    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      Map<String, dynamic> data = jsonDecode(response.body);
      List<dynamic> result = data['results'];
      // print('>>> location result length: ${result.length}');
      // for (var element in result) {
      //   print('>>> location result ${element.toString()}');
      // }

      List addressComponents = data["results"]![1]["address_components"];

      // 중요한 건 국가, 도시 (country는 무조건 가져오기)
      // city state country -> 세부 플래너에서 사용할 것이 무엇인지
      // this.route, this.neighborhood, this.village, this.city,
      // this.state, this.country
      // locality, political

      final List<String> locationInfo = List.generate(3, (_) => '').toList();

      for (var item in addressComponents) {
        locationIdx.containsKey(item['types'][0])
            ? locationInfo[locationIdx[item['types'][0]]!] =
                item['long_name'].trim()
            : null;
      }
      print('>>> ${locationInfo.toString()}');
      return locationInfo;
    }
    return null;
  }
}
