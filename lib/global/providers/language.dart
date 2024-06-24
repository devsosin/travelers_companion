import 'dart:io';

import 'package:flutter/material.dart';

class LangProvider with ChangeNotifier {
  String _lang = 'ko_KR'; // en_US

  LangProvider() {
    _checkDefaultLang();
  }

  Future<void> _checkDefaultLang() async {
    _lang = Platform.localeName;
    notifyListeners(); // 상태 변경 알림
  }

  String get lang => _lang;
}
