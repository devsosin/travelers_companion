import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user.dart';

import 'login.dart';
import 'mypage.dart';

class AuthScreen extends StatelessWidget {
  AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return context.watch<UserProvider>().isLogined
        ? MyPageScreen()
        : LoginScreen();
  }
}
