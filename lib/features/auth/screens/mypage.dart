import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/styles.dart';

import '../controllers/user.dart';
import '../services/user.dart';
import '../providers/user.dart';

class MyPageScreen extends StatefulWidget {
  const MyPageScreen({super.key});

  @override
  _MyPageState createState() => _MyPageState();
}

class _MyPageState extends State<MyPageScreen> {
  final userController = UserController(UserService());
  String? _username;
  String? _email;

  @override
  void initState() {
    super.initState();
    userController.checkTokenValid().then((userInfo) {
      setState(() {
        _username = userInfo['name'];
        // 이메일 정보, sns 계정 연동정보
        _email = userInfo['email'];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '안녕하세요, $_username님',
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
                  '로그인 정보',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0),
                ),
                Text('$_email')
              ],
            ),
          ),
          SizedBox(
            height: 18.0,
          ),
          BaseButtonComp(
              onClicked: () {
                userController
                    .resetToken()
                    .then((value) => context.read<UserProvider>().logout());
              },
              label: '로그아웃',
              iconColor: mainColor,
              bgColor: subColor),
        ],
      ),
    );
  }
}
