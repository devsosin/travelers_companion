import 'package:travelers_companion/features/map/model/location.dart';
import 'package:travelers_companion/features/map/model/location_res.dart';

import 'pin.dart';

class PinResponse {
  String _id;
  final Location location;
  final String memo;

  PinResponse({
    required id,
    required this.location,
    required this.memo,
  }) : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory PinResponse.fromJson(Map<String, dynamic> json) {
    return PinResponse(
      id: json['_id'] as String,
      location:
          LocationResponse.fromJson(json['location']).toEntity() as Location,
      memo: json['memo'] as String,
    );
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;

  Pin toEntity() {
    return Pin(id, location, memo);
  }
}

class PinListResponse {
  List<Pin> pins;

  PinListResponse({required this.pins});

  factory PinListResponse.fromJson(List<dynamic> json) {
    return PinListResponse(
      pins: json.map((e) => PinResponse.fromJson(e).toEntity()).toList(),
    );
  }
}
