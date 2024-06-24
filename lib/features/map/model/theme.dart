import 'place.dart';

class ThemePlace {
  final String _id;
  final String title;
  final List<Place> places;

  ThemePlace(String id, this.title, this.places) : _id = id;

  String get id => _id;
}
