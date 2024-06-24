import 'package:travelers_companion/features/map/model/location_req.dart';

class Location extends LocationCreateReq {
  final String _id;

  Location(String id, super.lat, super.lng, super.route, super.neighborhood,
      super.village, super.city, super.state, super.country)
      : _id = id;

  String get id => _id;

  @override
  Map<String, dynamic> toJson() => {
        '_id': _id,
        'lat': lat,
        'lng': lng,
        'route': route,
        'neighborhood': neighborhood,
        'village': village,
        'city': city,
        'state': state,
        'country': country,
      };
}

class LocationMarker {
  final String id;
  final String name;
  final String imageUrl;
  final double latitude;
  final double longitude;

  LocationMarker({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
  });
}
