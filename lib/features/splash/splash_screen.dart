import 'dart:async';

import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import '../home/base.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _Splash createState() => _Splash();
}

class _Splash extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    loadResources().then((_) => Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BaseApp(),
          settings: RouteSettings(name: "/home"),
        )));
  }

  Future<void> loadResources() async {
    // 전역적인 데이터 로딩 or BaseApp에서 필요한 데이터 전달
    await Future.delayed(Duration(seconds: 1)); // 예시로 2초 대기
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(children: [
      SizedBox(
          height: 280,
          child: Padding(
            padding: EdgeInsets.only(left: 40),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    guides.appText.slogan,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    guides.appText.appName,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  )
                ]),
          )),
      Flexible(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: const [
          CircularProgressIndicator(),
        ],
      ))
    ]));
  }
}
