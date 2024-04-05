import 'dart:async';

import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/label_inputs.dart';

import '../components/count_timer.dart';

class PhoneVerifyScreen extends StatefulWidget {
  PhoneVerifyScreen({super.key});

  @override
  _VerifyState createState() => _VerifyState();
}

class _VerifyState extends State<PhoneVerifyScreen> {
  bool _reset = false;
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer(Duration(milliseconds: 300), () {
        showSnackBar(context);
      });
    });
  }

  final scaffoldKey = GlobalKey<ScaffoldState>(); // Scaffold에 접근하기 위한 키
  void showSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('인증번호가 발송되었습니다.'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            key: scaffoldKey,
            appBar: AppBar(title: Text('인증번호 확인')),
            body: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Flexible(
                            flex: 6,
                            child: Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  BaseLabelInputField(
                                    label: '인증번호',
                                    hintText: '6자리 입력',
                                    onChanged: (s) {
                                      setState(() {
                                        _enabled = false;
                                        if (s.length == 6) {
                                          _enabled = true;
                                        }
                                      });
                                    },
                                    keyboardType: TextInputType.number,
                                    maxLength: 6,
                                  ),
                                  SizedBox(
                                      width: 72.0,
                                      height: 48.0,
                                      child: Center(
                                        child: CountdownTimer(reset: _reset),
                                      )),
                                ])),
                        SizedBox(width: 12.0),
                        Flexible(
                          flex: 4,
                          child: BaseButtonComp(
                              onClicked: () => setState(() {
                                    _reset = !_reset;
                                  }),
                              label: '인증번호 재발송',
                              iconColor: Color(0xFFF14567),
                              bgColor: Color(0xFFFFF0F2)),
                        )
                      ],
                    ),
                    SizedBox(height: 12.0),
                    BaseButtonComp(
                        onClicked: () {
                          // 검증

                          // 성공 시
                          // 인증 모달 닫기
                          Navigator.of(context).pop();
                          Navigator.of(context).pop();
                          // 로그인 완료 처리, 마이페이지로 이동

                          // 실패 시, 검증 실패 안내
                        },
                        label: '확인',
                        iconColor: Color(0xFFFEFEFE),
                        bgColor:
                            _enabled ? Color(0xFFF14567) : Color(0xFFDADADA))
                  ],
                ),
              ),
            )));
  }
}
