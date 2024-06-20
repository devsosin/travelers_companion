import '../model/user_req.dart';
import '../services/oauth.dart';

class GoogleLoginController {
  final OauthLoginService oauthLoginService;

  GoogleLoginController(this.oauthLoginService);

  Future<void> googleLogin(OauthLoginReq req) async {
    await oauthLoginService.login(req);
  }
}
