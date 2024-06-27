import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_naver_login/flutter_naver_login.dart';

import 'package:travelers_companion/global/constants/texts.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';

import '../providers/user.dart';
import '../constants/login_platform.dart';
import '../controllers/google_login.dart';
import '../controllers/naver_login.dart';
import '../model/user_req.dart';
import '../services/oauth.dart';
import 'email_login.dart';
import 'email_signup.dart';
import 'phone_login.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<LoginScreen> {
  final naverLoginController = NaverLoginController(OauthLoginService());
  final googleLoginController = GoogleLoginController(OauthLoginService());

  // 이메일 로그인 화면으로 이동하는 함수
  void _openEmailLoginScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => EmailLoginScreen()),
    );
  }

  // 이메일 회원가입 화면으로 이동하는 함수
  void _openEmailSignupScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => EmailSignupScreen()),
    );
  }

  // 핸드폰 로그인 화면으로 이동하는 함수
  void _openPhoneLoginScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => PhoneLoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(
          height: 280,
          child: Padding(
            padding: EdgeInsets.only(left: 40.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guides.appText.slogan,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    guides.appText.appName,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    guides.appText.together,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ]),
          )),
      Expanded(
          child: Padding(
        padding: EdgeInsets.all(10.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            BaseButtonComp(
              onClicked: () {
                FlutterNaverLogin.logIn().then((result) {
                  if (result.status == NaverLoginStatus.loggedIn) {
                    final req = OauthLoginReq(
                      username: result.account.id,
                      password: '${result.account.id}naver',
                      nickname: result.account.nickname,
                      platform: LoginPlatform.naver,
                      email: result.account.email,
                      phone: result.account.mobile,
                    );
                    naverLoginController.naverLogin(req).then((_) => context
                        .read<UserProvider>()
                        .login(result.account.id, result.account.nickname,
                            LoginPlatform.naver));

                    // print('accessToken = ${result.accessToken}');
                    // print('name = ${result.account.name}');
                    // print('nickname = ${result.account.nickname}');
                    // print('gender = ${result.account.gender}');
                    // print(
                    //     'birthDay = ${result.account.birthday} ${result.account.birthyear}');
                  }
                });
              },
              label: guides.loginPageText.naverLogin,
              iconColor: Colors.white,
              bgColor: Color(0xFF03C75A),
              imagePath: 'assets/icons/naver.png',
            ),
            SizedBox(
              height: 12,
            ),
            BaseButtonComp(
              onClicked: () {
                GoogleSignIn().signIn().then((googleUser) {
                  if (googleUser != null) {
                    final req = OauthLoginReq(
                      username: googleUser.id,
                      password: '${googleUser.id}google',
                      nickname: googleUser.displayName!,
                      platform: LoginPlatform.google,
                      email: googleUser.email,
                    );

                    googleLoginController.googleLogin(req).then((_) => context
                        .read<UserProvider>()
                        .login(googleUser.id, googleUser.displayName!,
                            LoginPlatform.google));
                  }
                });
              },
              label: guides.loginPageText.googleLogin,
              iconColor: Colors.black,
              bgColor: Colors.white,
              imagePath: 'assets/icons/google.png',
              hasborder: true,
            ),
            SizedBox(
              height: 12,
            ),
            BaseButtonComp(
              onClicked: () => _openPhoneLoginScreen(context),
              label: guides.loginPageText.phoneLogin,
              iconColor: Colors.black,
              bgColor: Colors.white,
              imagePath: 'assets/icons/phone.png',
              hasborder: true,
            ),
            SizedBox(height: 18),
            Row(
              children: [
                Spacer(),
                TextButton(
                  onPressed: () => _openEmailLoginScreen(context),
                  style: TextButton.styleFrom(
                      foregroundColor: Color(0xFF707070),
                      textStyle:
                          TextStyle(decoration: TextDecoration.underline)),
                  child: Text(guides.loginPageText.emailLogin),
                ),
                Text(
                  '|',
                  style: TextStyle(
                    color: Color(0xFFDADADA),
                  ),
                ),
                TextButton(
                  onPressed: () => _openEmailSignupScreen(context),
                  style: TextButton.styleFrom(
                      foregroundColor: Color(0xFF707070),
                      textStyle:
                          TextStyle(decoration: TextDecoration.underline)),
                  child: Text(guides.loginPageText.emailSignup),
                ),
                Spacer()
              ],
            ),
            SizedBox(
              height: 24,
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(foregroundColor: Color(0xFFDADADA)),
              child: Text(guides.loginPageText.loginProblem),
            )
          ],
        ),
      ))
    ]));
  }
}
