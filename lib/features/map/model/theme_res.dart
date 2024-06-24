import 'package:travelers_companion/features/map/model/place_res.dart';

import 'place.dart';
import 'theme.dart';

class ThemeResponse {
  String _id;
  final String title;
  final List<Place> places;

  ThemeResponse({required id, required this.places, required this.title})
      : _id = id;

  factory ThemeResponse.fromJson(Map<String, dynamic> json) {
    return ThemeResponse(
        id: json['_id'] as String,
        title: json['title'] as String,
        places: PlaceListResponse.fromJson(json['places']).places);
  }

  String get id => _id;

  ThemePlace toEntity() {
    return ThemePlace(id, title, places);
  }
}

class ThemeListResponse {
  List<ThemePlace> themes;

  ThemeListResponse({required this.themes});

  factory ThemeListResponse.fromJson(List<dynamic> json) {
    return ThemeListResponse(
      themes: json.map((e) => ThemeResponse.fromJson(e).toEntity()).toList(),
    );
  }
}
