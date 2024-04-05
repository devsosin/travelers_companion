import 'package:flutter/material.dart';

import '../views/openup_modal.dart';

void openModal(BuildContext context, String title, Widget child) {
  Route _createModal() {
    return PageRouteBuilder(
        opaque: false,
        pageBuilder: (context, animation, secondaryAnimation) =>
            AnimatedModalPage(title: title, child: child));
  }

  Navigator.of(context).push(_createModal());
}
