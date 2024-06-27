import 'place.dart';

class PlaceResponse {
  String _id;
  final String name;
  final bool isCity;
  final String country;
  final double lat;
  final double lng;
  final int clickCount;

  PlaceResponse(
      {required id,
      required this.name,
      required this.isCity,
      required this.country,
      required this.lat,
      required this.lng,
      required this.clickCount})
      : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory PlaceResponse.fromJson(Map<String, dynamic> json) {
    return PlaceResponse(
      id: json['_id'] as String,
      name: json['name'] as String,
      isCity: json['is_city'] as bool,
      country: json['country'] as String,
      lat: json['lat'] as double,
      lng: json['lng'] as double,
      clickCount: json['click_count'] as int,
    );
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;

  Place toEntity() {
    return Place(id, name, isCity, country, lat, lng, clickCount);
  }
}

class PlaceListResponse {
  List<Place> places;

  PlaceListResponse({required this.places});

  factory PlaceListResponse.fromJson(List<dynamic> json) {
    return PlaceListResponse(
      places: json.map((e) => PlaceResponse.fromJson(e).toEntity()).toList(),
    );
  }
}
