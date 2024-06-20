import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/login_platform.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/inputs.dart';

import '../controllers/user.dart';
import '../services/user.dart';
import '../providers/user.dart';

class EmailLoginScreen extends StatefulWidget {
  EmailLoginScreen({super.key});

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<EmailLoginScreen> {
  String _emailId = "";
  String _emailPw = "";

  final userController = UserController(UserService());

  @override
  void initState() {
    super.initState();
  }

  // 로그인 체크하여 전역상태에 전달
  void _loginWithEmail() async {
    userController.loginWithEmail(_emailId, _emailPw).then((value) {
      context
          .read<UserProvider>()
          .login(_emailId, _emailPw, LoginPlatform.email);
      Navigator.of(context).pop();
    }).onError((err, stack) {
      // 토스트 띄우기
      print('로그인 에러 >>> $err');
    });
  }

  void _setEmail(String x) {
    setState(() {
      _emailId = x;
    });
  }

  void _setPassword(String x) {
    setState(() {
      _emailPw = x;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      appBar: AppBar(title: Text('로그인')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            EmailInputField(
              label: '이메일',
              onChanged: _setEmail,
            ),
            SizedBox(height: 16.0),
            PasswordInputField(
                label: '비밀번호', onChanged: _setPassword, isPassword: true),
            SizedBox(height: 24.0),
            BaseButtonComp(
              onClicked: _loginWithEmail,
              label: '로그인',
              iconColor: Colors.white,
              bgColor: Color(0xFFF14567),
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(),
                TextButton(
                  onPressed: () => {},
                  style: TextButton.styleFrom(
                      foregroundColor: Color(0xFF707070),
                      textStyle:
                          TextStyle(decoration: TextDecoration.underline)),
                  child: Text('아이디 찾기'),
                ),
                Text(
                  '|',
                  style: TextStyle(
                    color: Color(0xFFDADADA),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                      foregroundColor: Color(0xFF707070),
                      textStyle:
                          TextStyle(decoration: TextDecoration.underline)),
                  child: Text('비밀번호 찾기'),
                ),
                SizedBox(),
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
