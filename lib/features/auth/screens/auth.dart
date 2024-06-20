import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/user.dart';
import '../services/user.dart';
import '../providers/user.dart';

import 'login.dart';
import 'mypage.dart';

class AuthScreen extends StatelessWidget {
  UserController userController;
  AuthScreen({super.key}) : userController = UserController(UserService());

  @override
  Widget build(BuildContext context) {
    return context.watch<UserProvider>().isLogined
        ? MyPageScreen()
        : LoginScreen();
  }
}
