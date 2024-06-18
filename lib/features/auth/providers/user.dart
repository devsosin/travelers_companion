import 'package:flutter/material.dart';
import '../controllers/user.dart';
import '../services/user.dart';

class UserProvider with ChangeNotifier {
  final UserController _userController = UserController(UserService());
  bool _isLogined = false; // 기본값을 false로 설정

  UserProvider() {
    _checkLoginStatus();
  }

  // 비동기 메서드로 로그인 상태 확인
  Future<void> _checkLoginStatus() async {
    try {
      Map<String, dynamic> userInfo = await _userController.checkTokenValid();
      if (userInfo['name'] != null) {
        _isLogined = true;
        notifyListeners(); // 상태 변경 알림
        return;
      }
    } catch (e) {
      print('>>> token failed? $e');
    }
    _isLogined = false;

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
