import 'package:flutter/cupertino.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';

import '../screens/phone_verify.dart';
import 'tou_check.dart';

class TermsOfUseModal extends StatefulWidget {
  TermsOfUseModal({super.key});

  @override
  _ModalState createState() => _ModalState();
}

class _ModalState extends State<TermsOfUseModal> {
  List<bool> _termsOfUse = [false, false, false, false];
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
  }

  void _setTermsOfUse(List<bool> x) {
    setState(() {
      _termsOfUse = x;
      bool enabled = false;
      if (_termsOfUse.sublist(0, 3).every((element) => element == true)) {
        enabled = true;
      }
      _enabled = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TermsOfUseCheckes(onChanged: _setTermsOfUse),
            SizedBox(height: 24.0),
            BaseButtonComp(
                onClicked: () {
                  if (!_enabled) return;

                  Navigator.of(context).pop();
                  // 인증번호 발송 요청 보낸 뒤 완료되면 change
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.of(context).push(PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          PhoneVerifyScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        const begin = Offset(1.0, 0.0); // 시작점: 오른쪽
                        const end = Offset.zero; // 끝점: 중앙
                        const curve = Curves.ease;

                        var tween = Tween(begin: begin, end: end)
                            .chain(CurveTween(curve: curve));
                        var offsetAnimation = animation.drive(tween);

                        return SlideTransition(
                          position: offsetAnimation,
                          child: child,
                        );
                      },
                    ));
                  });
                },
                label: '인증번호 발송',
                iconColor: Color(0xFFFEFEFE),
                bgColor: _enabled ? Color(0xFFF14567) : Color(0xFFDADADA))
          ],
        ));
  }
}
