import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/styles.dart';

class IconButtonComp extends StatelessWidget {
  final IconData icon;
  final String label;
  final void Function() onSelect;
  final Color iconColor;

  const IconButtonComp(
      {super.key,
      required this.onSelect,
      required this.label,
      required this.iconColor,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onSelect,
      style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      )).copyWith(overlayColor: buttonClickTransparent),
      child: Column(
        children: <Widget>[
          Icon(
            icon,
            color: iconColor,
            size: 28.0,
          ),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: iconColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
