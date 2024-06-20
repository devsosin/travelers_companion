import '../constants/login_platform.dart';

class UserResponse {
  String _id;
  String username;
  String nickname;
  LoginPlatform platform;

  UserResponse(
      {required String id,
      required this.username,
      required this.nickname,
      required this.platform})
      : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['_id'] as String,
      username: json['username'] as String,
      nickname: json['nickname'] as String,
      platform: toLoginPlatform(json['platform']),
    );
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;
}
