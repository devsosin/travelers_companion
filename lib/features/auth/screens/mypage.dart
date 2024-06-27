import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_naver_login/flutter_naver_login.dart';

import 'package:travelers_companion/global/constants/texts.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';

import '../constants/login_platform.dart';
import '../controllers/user.dart';
import '../services/user.dart';
import '../providers/user.dart';

class MyPageScreen extends StatelessWidget {
  UserController userController;
  MyPageScreen({super.key}) : userController = UserController(UserService());

  @override
  Widget build(BuildContext context) {
    String nickname = context.watch<UserProvider>().nickname;
    String username = context.watch<UserProvider>().username;
    LoginPlatform loginPlatform = context.watch<UserProvider>().loginPlatform;

    Future<void> logout() async {
      switch (loginPlatform) {
        case LoginPlatform.email:
          break;
        case LoginPlatform.naver:
          FlutterNaverLogin.logOut();
        case LoginPlatform.google:
          GoogleSignIn().signOut();
        default:
          return;
      }

      userController
          .resetToken()
          .then((value) => context.read<UserProvider>().logout());
    }

    return Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            guides.myPageText.welcomeText(nickname),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 36.0,
          ),
          Container(
            decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    color: gray3Color,
                  ),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                color: subColor),
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '${guides.myPageText.loginInfo} ${fromLoginPlatform(loginPlatform)}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
                ),
                // icon -> context.watch<UserProvider>().loginPlatform
                Text(username)
              ],
            ),
          ),
          SizedBox(
            height: 18.0,
          ),
          BaseButtonComp(
              onClicked: () => logout(),
              label: guides.myPageText.logout,
              iconColor: mainColor,
              bgColor: subColor),
        ],
      ),
    );
  }
}
