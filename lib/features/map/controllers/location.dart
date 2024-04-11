import 'package:travelers_companion/global/modules/token.dart';

import '../model/location_req.dart';
import '../model/location_res.dart';

import '../services/location.dart';

class LocationController {
  final LocationService locationService;
  final _secureTokenStorage = SecureTokenStorage();

  LocationController(this.locationService);

  Future<LocationResponse> createLocation(LocationCreateReq req) async {
    String? token = await _secureTokenStorage.getToken();
    if (token == null) throw Future.error('no token');

    return await locationService.createLocation(req, token);
  }
}
