import '../constants/login_platform.dart';
import '../model/user_req.dart';
import '../services/email_signup.dart';

bool isEmailValid(String email) {
  final regex = RegExp(r'^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
  return regex.hasMatch(email);
}

bool isPhoneValid(String phone) {
  final regex = RegExp(r'^010\d{8}$');
  return regex.hasMatch(phone);
}

// user controller로 관리
class EmailSignupController {
  final EmailSignupService emailSignupService;

  EmailSignupController(this.emailSignupService);

  Future<void> saveUser(String email, String password, String password2,
      String name, String phoneNumber, bool marketing) async {
    // 사용자 입력 검증 로직
    if (email.isEmpty ||
        password.isEmpty ||
        password2.isEmpty ||
        name.isEmpty ||
        phoneNumber.isEmpty) {
      // 에러 처리
      throw Exception('Field Required');
    }
    // 이메일 검증
    if (!isEmailValid(email)) {
      throw Exception('Email is not vaild form');
    }
    if (!isPhoneValid(phoneNumber)) {
      throw Exception('phone number is not vaild form');
    }

    if (password != password2) {
      // 비밀번호 불일치
      throw Exception('비밀번호가 일치하지 않습니다.');
    }

    // 모델 생성
    final user = UserSignupReq(
      username: email,
      password: password,
      nickname: name,
      email: email,
      phone: phoneNumber,
      platform: LoginPlatform.email,
    );

    // 서비스를 사용하여 저장
    print((await emailSignupService.saveUser(user)).toString());
  }
}
