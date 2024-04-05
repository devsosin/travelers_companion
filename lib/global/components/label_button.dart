import 'package:flutter/material.dart';

class BaseLabelButtonField extends StatefulWidget {
  final String label;
  final String hintText;
  final String value;
  final void Function() onClicked;

  // 값 받아오는 함수
  BaseLabelButtonField({
    super.key,
    required this.label,
    required this.value,
    required this.hintText,
    required this.onClicked,
  });

  @override
  _InputState createState() => _InputState();
}

class _InputState extends State<BaseLabelButtonField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant BaseLabelButtonField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      // 값이 바뀌었다면 컨트롤러를 업데이트합니다.
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          textAlign: TextAlign.start,
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(
          height: 48.0,
          child: TextButton(
              onPressed: widget.onClicked,
              style: TextButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  padding: EdgeInsets.all(0.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  )),
              child: TextField(
                enabled: false,
                controller: _controller,
                style: TextStyle(color: Color(0xFF222222)),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.all(10.0),
                  hintText: widget.hintText,
                  hintStyle: TextStyle(color: Color(0xFFDADADA)),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: _controller.text.isNotEmpty
                            ? Color(0xFF222222)
                            : Color(0xFFDADADA)),
                  ),
                ),
              )),
        )
      ],
    );
  }
}
