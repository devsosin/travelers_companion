import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/checkbox_button.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';
import 'package:travelers_companion/global/constants/texts.dart';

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
            label: guides.tocPageText.agreeAll,
            isChecked: _selectedValues.every((element) => element == true),
            onClicked: _checkAll,
            isBold: true),
        Divider(color: Color(0xFFDADADA)),
        CheckBoxButtonComp(
            label: guides.tocPageText.agreeAge,
            isChecked: _selectedValues[0],
            onClicked: () => _check(0)),
        CheckBoxButtonComp(
            label: guides.tocPageText.agreeTou,
            isChecked: _selectedValues[1],
            onClicked: () => _check(1),
            child: _ViewTermsButton(
                onPressed: () => openModal(context, guides.tocPageText.labelTou,
                    Text(guides.tocPageText.termsOfUse)))),
        CheckBoxButtonComp(
            label: guides.tocPageText.agreePp,
            isChecked: _selectedValues[2],
            onClicked: () => _check(2),
            child: _ViewTermsButton(
                onPressed: () => openModal(
                      context,
                      guides.tocPageText.labelPp,
                      Text(guides.tocPageText.privacyPolicy),
                    ))),
        CheckBoxButtonComp(
            label: guides.tocPageText.agreeMarketing,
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
