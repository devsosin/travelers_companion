import 'package:travelers_companion/features/map/model/location.dart';

class PinCreateReq {
  final Location location;
  final String memo;

  PinCreateReq(this.location, this.memo);

  Map<String, dynamic> toJson() => {
        'location': location.toJson(),
        'memo': memo,
      };
}
