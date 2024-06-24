import '../model/location_req.dart';
import '../model/location_res.dart';

import '../services/location.dart';

class LocationController {
  final LocationService locationService;

  LocationController(this.locationService);

  Future<LocationResponse> createLocation(
      double lat, double lng, List<String> locationInfo) async {
    LocationCreateReq locationReq = LocationCreateReq(
      lat,
      lng,
      locationInfo[0],
      locationInfo[1],
      locationInfo[2],
      locationInfo[3],
      locationInfo[4],
      locationInfo[5],
    );

    return await locationService.createLocation(locationReq);
  }

  Future<List<String>?> getLocationFromLatLng(double lat, double lng) async {
    return await locationService.getAddressFromLatLng(lat, lng);
  }
}
