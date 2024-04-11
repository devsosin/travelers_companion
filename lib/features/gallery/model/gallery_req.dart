import 'package:travelers_companion/features/map/model/location.dart';

class GalleryCreateReq {
  Location location;
  List<String> photos;
  DateTime traveledAt;

  GalleryCreateReq(
      {required this.location, required this.photos, required this.traveledAt});

  Map<String, dynamic> toJson() => {
        'location': location.toJson(),
        'photos': photos,
        'traveled_at': {
          '\$date': {
            '\$numberLong': traveledAt.millisecondsSinceEpoch.toString()
          }
        },
      };
}

// 이거 쉽게 처리할 수 없나..