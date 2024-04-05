import 'package:flutter/material.dart';
import 'package:travelers_companion/features/auth/components/tou_check.dart';
import 'package:travelers_companion/global/components/label_button.dart';
import 'package:travelers_companion/global/components/label_inputs.dart';
import 'package:travelers_companion/global/components/modal/services/open_modal.dart';

import '../components/toc_modal.dart';

class PhoneLoginScreen extends StatefulWidget {
  PhoneLoginScreen({super.key});

  @override
  _LoginState createState() => _LoginState();
}

enum _MobileCarrier {
  SKT,
  KT,
  LGU,
  MVNO_SKT,
  MVNO_KT,
  MVNO_LGU,
}

Map<_MobileCarrier, String> mobileCarrier = {
  _MobileCarrier.SKT: 'SKT',
  _MobileCarrier.KT: 'KT',
  _MobileCarrier.LGU: 'LG U+',
  _MobileCarrier.MVNO_SKT: 'SKT 알뜰폰',
  _MobileCarrier.MVNO_KT: 'KT 알뜰폰',
  _MobileCarrier.MVNO_LGU: 'LG U+ 알뜰폰',
};

class _LoginState extends State<PhoneLoginScreen> {
  _MobileCarrier? _mobileCarrier; // 통신사
  String _phoneNumber = "";
  String _rrnFront = "";
  String _rrnBack = "";
  String _name = "";

  @override
  void initState() {
    super.initState();
  }

  void _setMobileCarrier(_MobileCarrier mc) => setState(() {
        _mobileCarrier = mc;
      });

  void _setPhoneNumber(String x) => setState(() {
        _phoneNumber = x;
      });
  void _setRrnFront(String x) => setState(() {
        _rrnFront = x;
      });
  void _setRrnBack(String x) => setState(() {
        _rrnBack = x;
      });
  void _setName(String x) => setState(() {
        _name = x;
      });

  void _changedCheck() {
    // 키보드 내릴 때
    // FocusScope.of(context).unfocus();

    // 입력사항 전부 체크
    _name.isEmpty ? null : openModal(context, '서비스 약관 동의', TermsOfUseModal());
  }

  // 한번 체크한다음에는 next가 바뀌지 않도록

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              title: Text('휴대폰 번호 인증'),
            ),
            body: GestureDetector(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  _changedCheck();
                },
                child: Stack(
                  children: [
                    SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              BaseLabelButtonField(
                                  label: '통신사',
                                  hintText: '통신사를 선택해주세요.',
                                  value: _mobileCarrier != null
                                      ? mobileCarrier[_mobileCarrier!]!
                                      : '',
                                  onClicked: () => openModal(
                                      context,
                                      '통신사 선택',
                                      Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: mobileCarrier.entries
                                            .map(
                                              (entry) => TextButton(
                                                  style: TextButton.styleFrom(
                                                    padding: EdgeInsets.only(
                                                        left: 16.0),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    // 클릭했을 때 색깔 설정
                                                  ).copyWith(overlayColor:
                                                      MaterialStateProperty
                                                          .resolveWith<Color>(
                                                    (Set<MaterialState>
                                                        states) {
                                                      if (states.contains(
                                                          MaterialState
                                                              .pressed)) {
                                                        return Colors
                                                            .transparent;
                                                      }
                                                      return Colors.transparent;
                                                    },
                                                  )),
                                                  onPressed: () {
                                                    // 여기서 선택된 값 받기
                                                    _setMobileCarrier(
                                                        entry.key);
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text(
                                                    entry.value,
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF222222)),
                                                  )),
                                            )
                                            .toList(),
                                      ))),
                              SizedBox(height: 12.0),
                              Visibility(
                                  visible: _mobileCarrier != null,
                                  child: PhoneLabelInputField(
                                      label: '휴대폰 번호',
                                      hintText: '핸드폰번호를 입력해주세요.',
                                      maxLength: 11,
                                      onChanged: _setPhoneNumber)),
                              SizedBox(height: 12.0),
                              Visibility(
                                visible: _phoneNumber.length > 10,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Flexible(
                                        flex: 1,
                                        child: PhoneLabelInputField(
                                            label: '주민등록번호',
                                            hintText: '생년월일 6자리',
                                            maxLength: 6,
                                            onChanged: _setRrnFront)),
                                    Padding(
                                      padding: EdgeInsets.only(top: 20.0),
                                      child: Icon(
                                        Icons.horizontal_rule,
                                        color: Color(0xFFDADADA),
                                      ),
                                    ),
                                    Flexible(
                                      flex: 1,
                                      child: PasswordLabelInputField(
                                          label: '',
                                          hintText: '●●●●●●●',
                                          maxLength: 7,
                                          keyboardType: TextInputType.phone,
                                          onChanged: _setRrnBack),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 12.0),
                              Visibility(
                                  visible: _rrnFront.length == 6 &&
                                      _rrnBack.length == 7,
                                  child: BaseLabelInputField(
                                    label: '이름',
                                    hintText: '이름을 입력해주세요.',
                                    onChanged: _setName,
                                    onSubmitted: (x) => _changedCheck(),
                                  )),
                            ]),
                      ),
                    )
                  ],
                ))));
  }
}
