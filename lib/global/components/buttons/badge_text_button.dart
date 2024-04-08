import 'package:flutter/material.dart';

class TextBadgeButtonComp extends StatelessWidget {
  final String label;
  final void Function() onPressed;
  final Color textColor;

  const TextBadgeButtonComp(
      {super.key,
      required this.onPressed,
      required this.label,
      required this.textColor});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50.0),
          ).copyWith(side: BorderSide(color: Color(0xFFDADADA))),
        ),
        child: Badge(
          backgroundColor: Color(0XFFFEFEFE),
          textColor: textColor,
          label: Text(label,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0)),
        ));
  }
}
