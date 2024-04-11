import 'package:travelers_companion/features/auth/model/user_req.dart';
import 'package:travelers_companion/features/auth/services/user.dart';
import 'package:travelers_companion/global/modules/token.dart';

class UserController {
  final UserService userService;
  final SecureTokenStorage _secureTokenStorage = SecureTokenStorage();

  UserController(this.userService);

  Future<void> loginWithEmail(EmailLoginRequest emailLoginRequest) async {
    // login 검증
    // make function
    if (emailLoginRequest.emailId.isEmpty &&
        emailLoginRequest.emailPw.isEmpty) {
      throw Exception('Field Required');
    }

    // get token
    try {
      String token =
          (await userService.loginWithEmail(emailLoginRequest)).token;
      _secureTokenStorage.setToken(token);
    } catch (e) {
      throw Exception('login Failed');
    }
  }

  Future<void> checkTokenValid() async {
    String? token = await _secureTokenStorage.getToken();
    if (token != null) await userService.checkTokenValid(token);
  }

  // logout
  Future<void> resetToken() async {
    String? token = await _secureTokenStorage.getToken();
    if (token != null) await userService.logout(token);
    _secureTokenStorage.removeTokens();
  }
}
