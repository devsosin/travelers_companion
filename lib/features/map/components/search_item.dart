import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/styles.dart';

class SearchItemComp extends StatelessWidget {
  final String text;
  final void Function() onClick;
  const SearchItemComp({super.key, required this.text, required this.onClick});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onClick,
      style: TextButton.styleFrom(
          iconColor: gray0Color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          )).copyWith(overlayColor: buttonClickSubColor),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(color: gray0Color),
            ),
            Icon(Icons.location_on_outlined)
          ],
        ),
      ),
    );
  }
}
