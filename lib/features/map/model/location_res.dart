import 'location.dart';

class LocationResponse {
  String _id;
  final double lat;
  final double lng;

  final String route;
  final String neighborhood;
  final String village;
  final String city;
  final String state;
  final String country;

  LocationResponse(
      {required id,
      required this.lat,
      required this.lng,
      required this.route,
      required this.neighborhood,
      required this.village,
      required this.city,
      required this.state,
      required this.country})
      : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory LocationResponse.fromJson(Map<String, dynamic> json) {
    return LocationResponse(
      id: json['_id'] as String,
      lat: json['lat'] as double,
      lng: json['lng'] as double,
      route: json['route'] as String,
      neighborhood: json['neighborhood'] as String,
      village: json['village'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      country: json['country'] as String,
    );
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;

  Location toEntity() {
    return Location(
        id, lat, lng, route, neighborhood, village, city, state, country);
  }
}
