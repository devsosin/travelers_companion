import 'package:flutter/widgets.dart';
import 'package:travelers_companion/features/home/base.dart';
import 'package:travelers_companion/features/splash/splash_screen.dart';

class RouteName {
  static const splash = '/splash';
  static const home = '/home';
}

var namedRoutes = <String, WidgetBuilder>{
  RouteName.splash: (context) => SplashScreen(),
  RouteName.home: (context) => BaseApp(),
};
