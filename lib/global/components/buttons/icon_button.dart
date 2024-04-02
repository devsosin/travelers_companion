import 'package:flutter/material.dart';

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
