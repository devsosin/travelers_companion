import '../model/user_req.dart';
import '../services/oauth.dart';

class NaverLoginController {
  final OauthLoginService oauthLoginService;

  NaverLoginController(this.oauthLoginService);

  Future<void> naverLogin(OauthLoginReq req) async {
    await oauthLoginService.login(req);
  }
}
