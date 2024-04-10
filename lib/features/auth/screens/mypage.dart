import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travelers_companion/features/auth/controllers/user.dart';
import 'package:travelers_companion/features/auth/services/user.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/providers/user.dart';

class MyPageScreen extends StatefulWidget {
  const MyPageScreen({super.key});

  @override
  _MyPageState createState() => _MyPageState();
}

class _MyPageState extends State<MyPageScreen> {
  final userService = UserController(UserService());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      children: [
        Text('logined'),
        BaseButtonComp(
            onClicked: () {
              userService
                  .resetToken()
                  .then((value) => context.read<UserProvider>().logout());
            },
            label: '로그아웃',
            iconColor: gray3Color,
            bgColor: mainColor)
      ],
    ));
  }
}
