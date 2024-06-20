import 'package:flutter/material.dart';

class BadgeButtonComp extends StatelessWidget {
  final dynamic icon;
  final String label;
  final void Function() onPressed;
  final Color iconColor;

  const BadgeButtonComp(
      {super.key,
      required this.onPressed,
      required this.label,
      required this.iconColor,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            minimumSize: Size(0.0, 0.0)),
        child: Badge(
          backgroundColor: Color(0XFFFEFEFE),
          textColor: iconColor,
          label: Row(
            children: [
              icon == null
                  ? SizedBox()
                  : icon.runtimeType == IconData
                      ? Icon(
                          icon,
                          color: iconColor,
                        )
                      : Image.network(
                          icon,
                          width: 16.0,
                        ),
              SizedBox(width: 2.0),
              Text(label)
            ],
          ),
          largeSize: 28.0,
        ));
  }
}
