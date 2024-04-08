import 'package:flutter/material.dart';
import 'package:travelers_companion/global/constants/colors.dart';

MaterialStateProperty<Color> buttonClickTransparent =
    MaterialStateProperty.resolveWith<Color>(
  (Set<MaterialState> states) {
    if (states.contains(MaterialState.pressed)) {
      return Colors.transparent;
    }
    return Colors.transparent;
  },
);

MaterialStateProperty<Color> buttonClickSubColor =
    MaterialStateProperty.resolveWith<Color>(
  (Set<MaterialState> states) {
    if (states.contains(MaterialState.pressed)) {
      return subColor;
    }
    return subColor;
  },
);

RoundedRectangleBorder roundedBorder = RoundedRectangleBorder(
  side: BorderSide(width: 1, color: Color(0xFFDADADA)),
  borderRadius: BorderRadius.circular(10.0),
);

// textSmall

// textBig

// textTitle
// TextStyle(fontSize: 24, fontWeight: FontWeight.bold)