import 'package:flutter/material.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';

class SignupCompleteScreen extends StatelessWidget {
  final String emailId;

  SignupCompleteScreen({super.key, required this.emailId});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            body: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 72.0),
                        Text(
                          '환영합니다 !',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 36.0),
                        ),
                        SizedBox(height: 16.0),
                        Row(
                          children: [
                            Text(
                              '이메일 주소',
                              style: TextStyle(
                                  color: mainColor,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '를 인증해주세요',
                              style: TextStyle(fontSize: 18.0),
                            )
                          ],
                        ),
                        SizedBox(height: 48.0),
                        Text(
                          """이메일 주소 인증을 위한 메일이 발송되었습니다.\n\n회원가입 완료를 위한 
이메일 인증을 진행해주세요.

가입 이메일 주소 : $emailId

이메일 주소를 잘못 입력하신 경우
‘고객센터’ (sosincomp@gmail.com)로
이메일 주소 수정을 요청해 주시기 바랍니다.

이메일을 받지 못하셨나요?""",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: gray1Color),
                        ),
                        SizedBox(height: 16.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(child: Text('')),
                            Expanded(
                              flex: 2,
                              child: BaseButtonComp(
                                onClicked: () {},
                                label: '이메일 재발송',
                                iconColor: mainColor,
                                bgColor: subColor,
                                imagePath: Icons.email_outlined,
                              ),
                            ),
                            Flexible(child: Text('')),
                          ],
                        ),
                      ],
                    ),
                    BaseButtonComp(
                        onClicked: () {
                          Navigator.of(context).pop();
                        },
                        label: '홈으로 이동',
                        iconColor: gray3Color,
                        bgColor: mainColor)
                  ],
                ))));
  }
}
