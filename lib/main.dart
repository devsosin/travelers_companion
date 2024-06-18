import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/auth/providers/user.dart';
import 'features/home/base.dart';
import 'global/constants/routes.dart';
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

  // 여기에 사용자의 테마 선호도를 결정하는 로직을 포함시키거나,
  // 앱 상태 관리를 통해 전역적으로 관리할 수 있습니다.
  // 이 예제에서는 단순화를 위해 `ThemePreference.light`를 기본값으로 사용합니다.
  final ThemePreference userThemePreference = ThemePreference.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [routeObserver],
      initialRoute: RouteName.splash,
      theme:
          userThemePreference == ThemePreference.light ? light : null, // 라이트 테마
      darkTheme:
          userThemePreference == ThemePreference.dark ? dark : null, // 다크 테마
      themeMode: userThemePreference == ThemePreference.system // 시스템 테마 설정
          ? ThemeMode.system
          : (userThemePreference == ThemePreference.light
              ? ThemeMode.light
              : ThemeMode.dark),
      home: const BaseApp(),
      routes: namedRoutes,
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
