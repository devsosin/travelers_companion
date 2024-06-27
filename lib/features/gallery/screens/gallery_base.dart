import 'package:flutter/material.dart';

import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/texts.dart';

class GalleryBaseScreen extends StatelessWidget {
  String title;
  Widget child;
  GalleryBaseScreen({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Center(child: Text(title)),
              actions: [
                Padding(
                    padding: EdgeInsets.only(right: 16.0),
                    // onClick
                    child: Text(
                      guides.updateText,
                      style: TextStyle(
                          color: title.contains('기억하기') ||
                                  title.contains('Cherish')
                              ? gray3Color
                              : gray1Color),
                    ))
              ],
            ),
            body: SingleChildScrollView(
              child: Padding(padding: const EdgeInsets.all(16.0), child: child),
            )));
  }
}
