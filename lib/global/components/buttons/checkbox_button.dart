import 'package:flutter/material.dart';

class CheckBoxButtonComp extends StatelessWidget {
  final String label;
  final void Function() onClicked;
  final bool isChecked;
  final isBold;
  final Widget? child;

  const CheckBoxButtonComp({
    super.key,
    required this.onClicked,
    required this.label,
    this.isChecked = false,
    this.isBold = false,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onClicked,
        style: TextButton.styleFrom(
                padding: EdgeInsets.all(0.0),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap)
            .copyWith(overlayColor: MaterialStateProperty.resolveWith<Color>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.pressed)) {
              return Colors.transparent;
            }
            return Colors.transparent;
          },
        )),
        child: Row(
          children: <Widget>[
            Icon(Icons.check_circle,
                size: 24.0,
                color: isChecked ? Color(0xFFF14567) : Color(0xFFDADADA)),
            SizedBox(width: 6),
            Expanded(
                child: Text(label,
                    style: TextStyle(
                        color: Color(0xFF222222),
                        fontSize: 16.0,
                        fontWeight:
                            isBold ? FontWeight.bold : FontWeight.normal),
                    textAlign: TextAlign.left)),
            if (child != null) child!
          ],
        ));
  }
}
