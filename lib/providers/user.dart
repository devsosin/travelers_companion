import 'package:flutter/material.dart';

import '../global/modules/token.dart';

class UserProvider with ChangeNotifier {
  bool _isLogined = false; // 기본값을 false로 설정

  UserProvider() {
    _checkLoginStatus();
  }

  // 비동기 메서드로 로그인 상태 확인
  Future<void> _checkLoginStatus() async {
    try {
      final token = await SecureTokenStorage().getToken();
      _isLogined = token != null; // 토큰이 있으면 로그인 상태로 간주
    } catch (e) {
      _isLogined = false; // 에러가 발생하면 로그아웃 상태로 간주
    }
    notifyListeners(); // 상태 변경 알림
  }

  bool get isLogined => _isLogined;

  void login() {
    _isLogined = true;
    notifyListeners();
  }

  void logout() {
    _isLogined = false;
    notifyListeners();
  }
}
