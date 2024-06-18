import '../model/location_req.dart';
import '../model/location_res.dart';

import '../services/location.dart';

class LocationController {
  final LocationService locationService;

  LocationController(this.locationService);

  Future<LocationResponse> createLocation(LocationCreateReq req) async {
    return await locationService.createLocation(req);
  }
}
