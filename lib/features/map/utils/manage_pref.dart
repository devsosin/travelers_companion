import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveLastLocation(double latitude, double longitude) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setDouble('lastLatitude', latitude);
  await prefs.setDouble('lastLongitude', longitude);
}

Future<Map<String, double>?> getLastLocation() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  double? latitude = prefs.getDouble('lastLatitude');
  double? longitude = prefs.getDouble('lastLongitude');
  if (latitude != null && longitude != null) {
    return {'latitude': latitude, 'longitude': longitude};
  }
  return null;
}
