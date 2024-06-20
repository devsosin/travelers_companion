import 'package:flutter/material.dart';
import '../constants/login_platform.dart';
import '../controllers/user.dart';
import '../services/user.dart';

class UserProvider with ChangeNotifier {
  final UserController _userController = UserController(UserService());
  bool _isLogined = false; // 기본값을 false로 설정
  String _username = '';
  String _nickname = '';
  LoginPlatform _loginPlatform = LoginPlatform.none;

  UserProvider() {
    _checkLoginStatus();
  }

  // 비동기 메서드로 로그인 상태 확인

  Future<void> _checkLoginStatus() async {
    try {
      Map<String, dynamic> userInfo = await _userController.checkTokenValid();
      if (userInfo['username'] != '') {
        _isLogined = true;
        _username = userInfo['username'];
        _nickname = userInfo['nickname'];
        _loginPlatform = toLoginPlatform(userInfo['platform']);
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
  String get username => _username;
  String get nickname => _nickname;
  LoginPlatform get loginPlatform => _loginPlatform;

  void login(String username, String nickname, LoginPlatform loginPlatform) {
    _username = username;
    _nickname = nickname;
    _loginPlatform = loginPlatform;
    _isLogined = true;
    notifyListeners();
  }

  void logout() {
    _username = '';
    _nickname = '';
    _loginPlatform = LoginPlatform.none;
    _isLogined = false;
    notifyListeners();
  }
}
