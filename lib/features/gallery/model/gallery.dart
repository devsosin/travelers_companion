import 'package:travelers_companion/features/map/model/location.dart';

class Gallery {
  final String _id;
  final Location location;
  final List<String> photos;
  String seatNo;
  String flight;
  String gate;
  final DateTime? traveledAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Gallery(String id, this.location, this.photos, this.seatNo, this.flight,
      this.gate, this.traveledAt, this.createdAt, this.updatedAt)
      : _id = id;

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;
}
