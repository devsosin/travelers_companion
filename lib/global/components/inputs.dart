import 'package:flutter/material.dart';

class BaseInputField extends StatefulWidget {
  final String label;
  final TextInputType keyboardType;
  final bool isPassword;
  final void Function(String x) onChanged;

  // 값 받아오는 함수
  BaseInputField(
      {super.key,
      required this.label,
      required this.keyboardType,
      required this.onChanged,
      this.isPassword = false});

  @override
  _InputState createState() => _InputState();
}

class _InputState extends State<BaseInputField> {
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

  void _handleInput(text) {
    setState(() {
      this.text = text;
      widget.onChanged(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      focusNode: _focusNode,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(
            color: _focusNode.hasFocus
                ? Color(0xFFF14567)
                : text.isNotEmpty
                    ? Color(0xFF222222)
                    : Color(0xFFDADADA)),
        focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFF14567))),
        enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFDADADA))),
      ),
      keyboardType: widget.keyboardType,
      onChanged: _handleInput,
      obscureText: widget.isPassword,
    );
  }
}

class EmailInputField extends BaseInputField {
  EmailInputField(
      {super.key,
      super.keyboardType = TextInputType.emailAddress,
      required super.onChanged,
      required super.label});
}

class PasswordInputField extends BaseInputField {
  PasswordInputField(
      {super.key,
      super.keyboardType = TextInputType.text,
      required super.onChanged,
      super.isPassword = true,
      required super.label});
}

class PhoneInputField extends BaseInputField {
  PhoneInputField(
      {super.key,
      super.keyboardType = TextInputType.phone,
      required super.onChanged,
      required super.label});
}
