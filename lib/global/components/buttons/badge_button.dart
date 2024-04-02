import 'package:flutter/material.dart';

class BadgeButtonComp extends StatelessWidget {
  final IconData icon;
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
        child: Badge(
          backgroundColor: Color(0XFFFEFEFE),
          textColor: iconColor,
          label: Row(
            children: [
              Icon(
                icon,
                color: iconColor,
              ),
              Text(label)
            ],
          ),
          largeSize: 28.0,
        ));
  }
}
