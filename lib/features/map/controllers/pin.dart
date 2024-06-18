import 'package:travelers_companion/features/map/model/location.dart';

import '../model/pin_req.dart';
import '../model/pin_res.dart';

import '../services/pin.dart';

class PinController {
  final PinService pinService;

  PinController(this.pinService);

  Future<PinResponse> createPin(Location location, String memo) async {
    return await pinService.createPin(PinCreateReq(location, memo));
  }

  Future<PinListResponse> getPins() async {
    return await pinService.getPins();
  }

  Future<void> removePin(String pinId) async {
    await pinService.removePin(pinId);
  }
}
