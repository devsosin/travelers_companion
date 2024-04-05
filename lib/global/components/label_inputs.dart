import 'package:flutter/material.dart';

class BaseLabelInputField extends StatefulWidget {
  final String label;
  final String hintText;
  final int? maxLength;
  final TextInputType keyboardType;
  final bool isPassword;
  final void Function(String x) onChanged;
  final void Function(String x)? onSubmitted;

  BaseLabelInputField(
      {super.key,
      required this.label,
      required this.hintText,
      required this.onChanged,
      this.onSubmitted,
      this.maxLength,
      this.keyboardType = TextInputType.text,
      this.isPassword = false});

  @override
  _InputState createState() => _InputState();
}

class _InputState extends State<BaseLabelInputField> {
  final FocusNode _focusNode = FocusNode();
  String text = '';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    // 위젯이 Dispose될 때 리스너를 제거합니다.
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    // FocusNode의 상태가 변경되면 위젯을 재빌드합니다.
    setState(() {}); // 상태 갱신을 위해 setState를 호출합니다.
  }

  void _handleInput(x) {
    setState(() {
      text = x;
      widget.onChanged(x);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          textAlign: TextAlign.start,
          style: TextStyle(
              fontSize: 16,
              color:
                  _focusNode.hasFocus ? Color(0xFFF14567) : Color(0xFF222222)),
        ),
        SizedBox(
            height: 48.0,
            child: TextField(
              focusNode: _focusNode,
              maxLength: widget.maxLength,
              onSubmitted: widget.onSubmitted,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.all(10.0),
                counterText: '',
                hintText: widget.hintText,
                hintStyle: TextStyle(color: Color(0xFFDADADA)),
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFF14567))),
                enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: text.isNotEmpty
                            ? Color(0xFF222222)
                            : Color(0xFFDADADA))),
              ),
              keyboardType: widget.keyboardType,
              onChanged: _handleInput,
              obscureText: widget.isPassword,
            ))
      ],
    );
  }
}

class EmailLabelInputField extends BaseLabelInputField {
  EmailLabelInputField({
    super.key,
    super.maxLength,
    super.keyboardType = TextInputType.emailAddress,
    required super.label,
    required super.hintText,
    required super.onChanged,
  });
}

class PasswordLabelInputField extends BaseLabelInputField {
  PasswordLabelInputField({
    super.key,
    super.maxLength,
    super.keyboardType = TextInputType.text,
    required super.label,
    required super.hintText,
    required super.onChanged,
    super.isPassword = true,
  });
}

class PhoneLabelInputField extends BaseLabelInputField {
  PhoneLabelInputField({
    super.key,
    super.maxLength,
    super.keyboardType = TextInputType.phone,
    required super.label,
    required super.hintText,
    required super.onChanged,
  });
}
