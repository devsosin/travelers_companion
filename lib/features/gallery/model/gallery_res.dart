import 'package:travelers_companion/features/map/model/location.dart';
import 'package:travelers_companion/features/map/model/location_res.dart';

import 'gallery.dart';

class GalleryResponse {
  // List<Gallery>
  String _id;
  Location location;
  List<String> photos;
  String seatNo;
  String flight;
  String gate;

  String? traveledAt;
  String? createdAt;
  String? updatedAt;

  GalleryResponse({
    required String id,
    required this.location,
    required this.photos,
    required this.seatNo,
    required this.flight,
    required this.gate,
    required this.traveledAt,
    required this.createdAt,
    required this.updatedAt,
  }) : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory GalleryResponse.fromJson(Map<String, dynamic> json) {
    return GalleryResponse(
      id: json['_id'] as String,
      location: LocationResponse.fromJson(json['location']).toEntity(),
      photos: List.from(json['photos']),
      seatNo: json['seat_no'] as String,
      flight: json['flight'] as String,
      gate: json['gate'] as String,
      traveledAt: json['traveled_at']?['\$date']['\$numberLong'],
      createdAt: json['created_at']?['\$date']['\$numberLong'],
      updatedAt: json['updated_at']?['\$date']['\$numberLong'],
    );
  }

  DateTime? changeDt(String? x) {
    if (x != null) return DateTime.fromMillisecondsSinceEpoch(int.parse(x));
  }

  Gallery toEntity() {
    return Gallery(id, location, photos, seatNo, flight, gate,
        changeDt(traveledAt), changeDt(createdAt), changeDt(updatedAt));
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;
}

class GalleryListResponse {
  List<Gallery> galleries;

  GalleryListResponse({required this.galleries});

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory GalleryListResponse.fromJson(List<dynamic> json) {
    return GalleryListResponse(
      galleries:
          json.map((e) => GalleryResponse.fromJson(e).toEntity()).toList(),
      // id: json['_id'] as String,
      // location: LocationResponse.fromJson(json).toEntity(),
      // photos: json['photos'] as List<String>,
      // traveledAt: json['traveled_at'] as DateTime,
      // createdAt: json['createdAt'] as DateTime,
      // updatedAt: json['updatedAt'] as DateTime,
    );
  }
}
