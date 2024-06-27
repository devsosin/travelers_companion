import 'package:flutter/material.dart';

import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/constants/colors.dart';
import 'package:travelers_companion/global/constants/texts.dart';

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
                          guides.emailCompletePage.welcome,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 36.0),
                        ),
                        SizedBox(height: 16.0),
                        Row(
                          children: [
                            Text(
                              guides.emailCompletePage.emailTitle,
                              style: TextStyle(
                                  color: mainColor,
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              guides.emailCompletePage.verifyText,
                              style: TextStyle(fontSize: 18.0),
                            )
                          ],
                        ),
                        SizedBox(height: 48.0),
                        Text(
                          guides.emailCompletePage.guideVerify(emailId),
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
                                label: guides.emailCompletePage.sendAgain,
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
                        label: guides.emailCompletePage.toHome,
                        iconColor: gray3Color,
                        bgColor: mainColor)
                  ],
                ))));
  }
}
