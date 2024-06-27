import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:travelers_companion/features/splash/splash_screen.dart';
import 'features/auth/providers/user.dart';
import 'global/constants/theme.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void main() async {
  await dotenv.load(fileName: 'assets/.env'); // .env 파일 로드

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => UserProvider()),
  ], child: const TCApp()));
}

class TCApp extends StatelessWidget {
  const TCApp({super.key});

  final ThemePreference userThemePreference = ThemePreference.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [routeObserver],
      debugShowCheckedModeBanner: false,
      theme:
          userThemePreference == ThemePreference.light ? light : null, // 라이트 테마
      darkTheme:
          userThemePreference == ThemePreference.dark ? dark : null, // 다크 테마
      themeMode: userThemePreference == ThemePreference.system // 시스템 테마 설정
          ? ThemeMode.system
          : (userThemePreference == ThemePreference.light
              ? ThemeMode.light
              : ThemeMode.dark),
      home: SplashScreen(),
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => _UnknownPage());
      },
    );
  }
}

class _UnknownPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Error'),
      ),
      body: Center(
        child: Text('404 - Page Not Found!'),
      ),
    );
  }
}
