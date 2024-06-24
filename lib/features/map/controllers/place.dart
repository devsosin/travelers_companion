import '../model/place_res.dart';

import '../services/place.dart';

class PlaceController {
  final PlaceService placeService;

  PlaceController(this.placeService);

  Future<PlaceListResponse> getPlaces() async {
    return await placeService.getPlaces();
  }

  Future<void> clickPlace(String placeId) async {
    await placeService.clickPlace(placeId);
  }
}
