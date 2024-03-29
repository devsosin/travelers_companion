import 'package:flutter/material.dart';
import 'package:travelers_companion/features/splash/splash.dart';

void main() {
  runApp(const InitApp());
}

class InitApp extends StatelessWidget {
  const InitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
      routes: {
        '/app': (context) => MyApp(),
      },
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
          top: true,
          bottom: true,
          left: true,
          right: true,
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
