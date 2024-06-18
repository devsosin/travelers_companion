import 'package:travelers_companion/features/map/model/pin_req.dart';

class Pin extends PinCreateReq {
  final String _id;

  Pin(String id, super.location, super.memo) : _id = id;

  String get id => _id;

  @override
  Map<String, dynamic> toJson() => {
        '_id': _id,
        'location': location.toJson(),
        'memo': memo,
      };
}
