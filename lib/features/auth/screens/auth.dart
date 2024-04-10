import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travelers_companion/features/auth/screens/login.dart';
import 'package:travelers_companion/providers/user.dart';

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
