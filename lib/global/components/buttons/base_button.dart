import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/styles.dart';

class BaseButtonComp extends StatelessWidget {
  final String label;
  final void Function() onClicked;
  final Color iconColor;
  final Color bgColor;
  final dynamic imagePath;
  final bool hasborder;

  const BaseButtonComp({
    super.key,
    required this.onClicked,
    required this.label,
    required this.iconColor,
    required this.bgColor,
    this.imagePath,
    this.hasborder = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
        style: TextButton.styleFrom(
          minimumSize: Size(double.infinity, 48.0),
          backgroundColor: bgColor, // 버튼 배경색 설정
          // padding: EdgeInsets.all(0.0), 패딩 제거
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ).copyWith(
            side: hasborder
                ? BorderSide(color: Color(0xFFDADADA))
                : BorderSide(width: 0.0, color: Colors.white),
          ),
        ).copyWith(overlayColor: buttonClickTransparent),
        onPressed: onClicked,
        child: Row(
          children: <Widget>[
            if (imagePath != null)
              IconButton(
                onPressed: onClicked,
                icon: imagePath is String
                    ? Image.asset(imagePath!)
                    : Icon(imagePath),
                iconSize: 24.0,
                padding: EdgeInsets.all(0.0),
                color: iconColor,
              ),
            Expanded(
                child: Text(
              label,
              style: TextStyle(color: iconColor, fontSize: 18.0),
              textAlign: TextAlign.center,
            ))
          ],
        ));
  }
}
