import 'package:flutter/material.dart';
import 'features/home/base.dart';
import 'global/constants/routes.dart';
import 'global/constants/theme.dart';

void main() {
  runApp(const TCApp());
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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Column(children: [
            Text(
              // 작성하고 싶은 글
              '헬로 플러터 !',
              // 글자에 스타일 적용
              style: TextStyle(
                // 글자 크기
                fontSize: 16.0,
                // 글자 굵기
                fontWeight: FontWeight.w700,
                // 글자 색상
                color: Colors.blue,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            TextButton(
                onPressed: () {
                  print("hello");
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: Text('텍스트 버튼')),
            const SizedBox(
              height: 12,
            ),
            OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                ),
                child: Text('아웃라인')),
            const SizedBox(
              height: 12,
            ),
            ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: Text('엘레')),
            const SizedBox(
              height: 12,
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.home)),
            const SizedBox(
              height: 12,
            ),
            GestureDetector(
              onTap: () {
                print('tab');
              },
              onDoubleTap: () {
                print('double tab');
              },
              onLongPress: () {
                print('long~');
              },
              child: Container(
                decoration: BoxDecoration(color: Colors.red),
                width: 100.0,
                height: 100.0,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            FloatingActionButton(
              onPressed: () {},
              child: Text('hello'),
            ),
          ]),
        ),
      ),
      // 글자 Text()
      //이미지 Image.asset('assets/는 빼고 경로 작성하면 됨')
      //아이콘 Icon(Icons.아이콘이름)
      //박스 Container( width, height, color) 단위는 LP
      // Center( child: ) 내 자식의 기준점을 가운데로

      // 위젯 ( child 위젯() )
    );
  }
}
