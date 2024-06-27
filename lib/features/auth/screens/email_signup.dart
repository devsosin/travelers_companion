import 'package:flutter/material.dart';
import 'package:travelers_companion/features/auth/controllers/email_signup.dart';
import 'package:travelers_companion/features/auth/screens/signup_complete.dart';
import 'package:travelers_companion/features/auth/services/email_signup.dart';
import 'package:travelers_companion/global/components/buttons/base_button.dart';
import 'package:travelers_companion/global/components/label_inputs.dart';
import 'package:travelers_companion/global/constants/texts.dart';

import '../components/tou_check.dart';

class EmailSignupScreen extends StatefulWidget {
  EmailSignupScreen({super.key});

  @override
  _SignupState createState() => _SignupState();
}

class _SignupState extends State<EmailSignupScreen> {
  String _emailId = "";
  String _emailPw = "";
  String _emailPwConfirm = "";
  String _name = "";
  String _phone = "";
  // data로 관리 -> 3가지
  List<bool> _termsOfUse = [false, false, false, false];
  bool _enabled = false;

  final emailSignupController = EmailSignupController(EmailSignupService());

  // 입력시 오류 처리

  @override
  void initState() {
    super.initState();
  }

  // 회원가입 (submitForm 컴포넌트로 통합 -> 일반화 -> dataFormat)
  void _signupWithEmail() async {
    // print(
    //     '회원가입 --- $_emailId $_emailPw$_emailPwConfirm$_name$_phone$_termsOfUse');

    // 에러 발생
    try {
      await emailSignupController.saveUser(_emailId, _emailPw, _emailPwConfirm,
          _name, _phone, _termsOfUse[_termsOfUse.length - 1]);
    } catch (e) {
      print(e);
      return;
    }

    Navigator.of(context).pop();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context).push(PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            SignupCompleteScreen(emailId: _emailId),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0); // 시작점: 오른쪽
          const end = Offset.zero; // 끝점: 중앙
          const curve = Curves.ease;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
      ));
    });
  }

  void _checkFilled() {
    bool enabled = false;
    if (_emailId.isNotEmpty &&
        _emailPw.isNotEmpty &&
        _emailPwConfirm.isNotEmpty &&
        _name.isNotEmpty &&
        _phone.isNotEmpty &&
        _termsOfUse.sublist(0, 3).every((element) => element == true)) {
      enabled = true;
    }
    setState(() {
      _enabled = enabled;
    });
  }

  void _setEmail(String x) {
    setState(() {
      _emailId = x;
    });
    _checkFilled();
  }

  void _setPassword(String x) {
    setState(() {
      _emailPw = x;
    });
    _checkFilled();
  }

  void _setPasswordConfirm(String x) {
    setState(() {
      _emailPwConfirm = x;
    });
    _checkFilled();
  }

  void _setName(String x) {
    setState(() {
      _name = x;
    });
    _checkFilled();
  }

  void _setPhone(String x) {
    setState(() {
      _phone = x;
    });
    _checkFilled();
  }

  void _setTermsOfUse(List<bool> x) {
    setState(() {
      _termsOfUse = x;
    });
    _checkFilled();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(title: Text(guides.emailSignupText.title)),
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // 색깔이 같이 바뀌게 (focus check) (inputbox 만들기)
                    // passwordInput, emailInput, 별도로 제작
                    EmailLabelInputField(
                        label: guides.emailSignupText.emailLabel,
                        hintText: guides.emailSignupText.emailHint,
                        onChanged: _setEmail),
                    SizedBox(height: 16.0),
                    PasswordLabelInputField(
                        label: guides.emailSignupText.passwordLabel,
                        hintText: guides.emailSignupText.passwordHint,
                        onChanged: _setPassword),
                    PasswordLabelInputField(
                        label: guides.emailSignupText.passwordConfirmLabel,
                        hintText: guides.emailSignupText.passwordConfirmHint,
                        onChanged: _setPasswordConfirm),
                    SizedBox(height: 16.0),
                    BaseLabelInputField(
                        label: guides.emailSignupText.fullNameLabel,
                        hintText: guides.emailSignupText.fullNameHint,
                        onChanged: _setName),
                    SizedBox(height: 16.0),
                    PhoneLabelInputField(
                        label: guides.emailSignupText.phoneLabel,
                        hintText: guides.emailSignupText.phoneHint,
                        onChanged: _setPhone),
                    SizedBox(height: 24.0),
                    // 약관 동의 관리
                    TermsOfUseCheckes(onChanged: _setTermsOfUse),
                    SizedBox(height: 24),
                    BaseButtonComp(
                        onClicked: _signupWithEmail,
                        label: guides.emailSignupText.confirmSignup,
                        iconColor: Colors.white,
                        // 활성화, 비활성화 처리
                        bgColor:
                            _enabled ? Color(0xFFF14567) : Color(0xFFDADADA)),
                  ],
                ),
              ),
            )));
  }
}
