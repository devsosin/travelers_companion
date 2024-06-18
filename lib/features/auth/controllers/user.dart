import 'package:travelers_companion/features/auth/services/user.dart';

class UserController {
  final UserService userService;

  UserController(
    this.userService,
  );

  Future<void> loginWithEmail(String username, String password) async {
    if (username.isEmpty && password.isEmpty) {
      throw Exception('Field Required');
    }

    try {
      await userService.loginWithEmail(username, password);
    } catch (e) {
      throw Exception('login Failed');
    }
  }

  // refreshToken 있는지, 있다면 login 상태 처리
  Future<Map<String, dynamic>> checkTokenValid() async {
    return await userService.checkTokenValid();
  }

  // logout
  Future<void> resetToken() async {
    await userService.logout();
  }
}
