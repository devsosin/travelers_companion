import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';

import 'email_login.dart';
import 'email_signup.dart';
import 'phone_login.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                children: const [
                  Text(
                    '여행은 너와 함께',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '나란히 여행',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '우리의 여정 함께하기',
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
              onClicked: () {},
              label: '네이버로 로그인하기',
              iconColor: Colors.white,
              bgColor: Color(0xFF03C75A),
              imagePath: 'assets/icons/naver.png',
            ),
            SizedBox(
              height: 12,
            ),
            BaseButtonComp(
              onClicked: () {},
              label: '구글로 로그인하기',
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
              label: '휴대폰번호로 로그인하기',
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
                  child: Text('이메일로 로그인'),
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
                  child: Text('이메일로 회원가입'),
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
              child: Text('로그인에 문제가 있으신가요?'),
            )
          ],
        ),
      ))
    ]));
  }
}
