import '../constants/login_platform.dart';

class UserSignupReq {
  String username;
  String password;
  String nickname;
  String? email;
  String? phone;
  // String? profileImg; // 없음
  LoginPlatform platform;

  UserSignupReq(
      {required this.username,
      required this.password,
      required this.nickname,
      this.email,
      this.phone,
      required this.platform});

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        'nickname': nickname,
        'email': email,
        'phone': phone,
        'platform': fromLoginPlatform(platform),
      };
}

class OauthLoginReq extends UserSignupReq {
  OauthLoginReq(
      {required super.username,
      required super.password,
      required super.nickname,
      super.email,
      super.phone,
      required super.platform});
}
