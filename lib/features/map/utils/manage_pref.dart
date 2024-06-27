import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveLastLocation(
    double latitude, double longitude, double zoom) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setDouble('lastLatitude', latitude);
  await prefs.setDouble('lastLongitude', longitude);
  await prefs.setDouble('lastZoom', zoom);
}

Future<Map<String, double>?> getLastLocation() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  double? latitude = prefs.getDouble('lastLatitude');
  double? longitude = prefs.getDouble('lastLongitude');
  double? zoom = prefs.getDouble('lastZoom');
  if (latitude != null && longitude != null && zoom != null) {
    return {'latitude': latitude, 'longitude': longitude, 'zoom': zoom};
  }
  return null;
}
