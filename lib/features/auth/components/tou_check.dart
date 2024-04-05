import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/checkbox_button.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';

class TermsOfUseCheckes extends StatefulWidget {
  void Function(List<bool> x) onChanged;

  TermsOfUseCheckes({super.key, required this.onChanged});

  @override
  _TermsOfUseState createState() => _TermsOfUseState();
}

class _TermsOfUseState extends State<TermsOfUseCheckes> {
  List<bool> _selectedValues = [false, false, false, false];

  void _checkAll() {
    setState(() {
      if (_selectedValues.every((element) => element == true)) {
        _selectedValues = _selectedValues.map((element) => false).toList();
      } else {
        _selectedValues = _selectedValues.map((element) => true).toList();
      }

      widget.onChanged(_selectedValues);
    });
  }

  void _check(int idx) {
    setState(() {
      _selectedValues[idx] = !_selectedValues[idx];
      widget.onChanged(_selectedValues);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        CheckBoxButtonComp(
            label: '약관 전체 동의',
            isChecked: _selectedValues.every((element) => element == true),
            onClicked: _checkAll,
            isBold: true),
        Divider(color: Color(0xFFDADADA)),
        CheckBoxButtonComp(
            label: '(필수) 본인은 만 14세 이상입니다.',
            isChecked: _selectedValues[0],
            onClicked: () => _check(0)),
        CheckBoxButtonComp(
            label: '(필수) 서비스 이용약관 동의',
            isChecked: _selectedValues[1],
            onClicked: () => _check(1),
            child: _ViewTermsButton(
                onPressed: () => openModal(
                    context,
                    '이용약관',
                    Container(
                      height: 120,
                      color: Colors.red,
                      child: Text('hello'),
                    )))),
        CheckBoxButtonComp(
            label: '(필수) 개인정보 수집 및 이용 동의',
            isChecked: _selectedValues[2],
            onClicked: () => _check(2),
            child: _ViewTermsButton(
                onPressed: () => openModal(
                      context,
                      '이용약관',
                      Container(
                        height: 120,
                        color: Colors.red,
                        child: Text('hello'),
                      ),
                    ))),
        CheckBoxButtonComp(
            label: '(선택) 광고성 정보 수신 동의',
            isChecked: _selectedValues[3],
            onClicked: () => _check(3)),
      ],
    );
  }
}

class _ViewTermsButton extends StatelessWidget {
  void Function() onPressed;
  _ViewTermsButton({super.key, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom().copyWith(
            overlayColor: MaterialStateProperty.resolveWith<Color>(
          (Set<MaterialState> states) {
            if (states.contains(MaterialState.pressed)) {
              return Colors.transparent;
            }
            return Colors.transparent;
          },
        )),
        child: Text('보기', style: TextStyle(color: Color(0xFFDADADA))));
  }
}
