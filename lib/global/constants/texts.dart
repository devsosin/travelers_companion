import 'dart:io';

import 'package:travelers_companion/global/constants/toc.dart';

class BottomNavText {
  final String home;
  final String planner;
  final String login;
  final String mypage;

  const BottomNavText(
      {required this.home,
      required this.planner,
      required this.login,
      required this.mypage});
}

const BOTTOM_KR =
    BottomNavText(home: "홈", planner: "플래너", login: '로그인', mypage: '마이페이지');
const BOTTOM_EN = BottomNavText(
    home: "Home", planner: "Planner", login: 'Login', mypage: 'MyPage');

class LoginPageText {
  final String googleLogin;
  final String naverLogin;
  final String emailLogin;
  final String emailSignup;
  final String phoneLogin;
  final String loginProblem;

  const LoginPageText(
      {required this.googleLogin,
      required this.naverLogin,
      required this.emailLogin,
      required this.emailSignup,
      required this.phoneLogin,
      required this.loginProblem});

  // 메서드로 만들어놓기?
}

const LOGIN_KR = LoginPageText(
    googleLogin: '구글로 로그인하기',
    naverLogin: '네이버로 로그인하기',
    emailLogin: '이메일로 로그인',
    emailSignup: '이메일로 회원가입',
    phoneLogin: '휴대폰번호로 로그인하기',
    loginProblem: '로그인에 문제가 있으신가요?');
const LOGIN_EN = LoginPageText(
    googleLogin: 'Log in with Google',
    naverLogin: 'Log in with Naver',
    emailLogin: 'Log in with Email',
    emailSignup: 'Sign up with Email',
    phoneLogin: 'Log in with Phone',
    loginProblem: 'Do you have trouble signing in?');

class AppText {
  final String slogan;
  final String appName;
  final String together;

  const AppText(
      {required this.slogan, required this.appName, required this.together});
}

const AppText APP_KR =
    AppText(slogan: '여행은 너와 함께', appName: '나란히 여행', together: '우리의 여정 함께하기');
const AppText APP_EN = AppText(
    slogan: 'Traveling with you',
    appName: 'Travelers Companion',
    together: 'Sharing Our Journey');

class EmailSignupText {
  final String title;
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String passwordHint;
  final String passwordConfirmLabel;
  final String passwordConfirmHint;
  final String fullNameLabel;
  final String fullNameHint;
  final String phoneLabel;
  final String phoneHint;
  final String confirmSignup;

  const EmailSignupText(
      {required this.title,
      required this.emailLabel,
      required this.emailHint,
      required this.passwordLabel,
      required this.passwordHint,
      required this.passwordConfirmLabel,
      required this.passwordConfirmHint,
      required this.fullNameLabel,
      required this.fullNameHint,
      required this.phoneLabel,
      required this.phoneHint,
      required this.confirmSignup});
}

class EmailSignupKR extends EmailSignupText {
  const EmailSignupKR({
    super.title = '회원가입',
    super.emailLabel = '이메일',
    super.emailHint = '이메일을 입력해주세요.',
    super.passwordLabel = '비밀번호',
    super.passwordHint = '비밀번호는 영문/숫자/특수문자 8~20자리입니다.',
    super.passwordConfirmLabel = '',
    super.passwordConfirmHint = '비밀번호를 한 번 더 입력해주세요.',
    super.fullNameLabel = '이름',
    super.fullNameHint = '이름을 입력해주세요.',
    super.phoneLabel = '휴대폰 번호',
    super.phoneHint = '핸드폰번호를 (-) 없이 입력해주세요.',
    super.confirmSignup = '동의하고 가입하기',
  });
}

class EmailSignupEN extends EmailSignupText {
  const EmailSignupEN(
      {super.title = 'Sign Up',
      super.emailLabel = 'Email',
      super.emailHint = 'Please enter your email.',
      super.passwordLabel = 'Password',
      super.passwordHint =
          'Password must be 8 to 20 letters/numbers/special characters.',
      super.passwordConfirmLabel = '',
      super.passwordConfirmHint = 'Please enter your password again.',
      super.fullNameLabel = 'Name',
      super.fullNameHint = 'Please enter your name',
      super.phoneLabel = 'Phone',
      super.phoneHint = 'Please enter your mobile phone number without (-)',
      super.confirmSignup = 'Confirm Signup'});
}

class EmailLoginPage {
  final String title;
  final String username;
  final String password;
  final String loginBtn;
  final String findUsername;
  final String findPassword;

  const EmailLoginPage({
    required this.title,
    required this.username,
    required this.password,
    required this.loginBtn,
    required this.findUsername,
    required this.findPassword,
  });
}

class EmailLoginPageKR extends EmailLoginPage {
  const EmailLoginPageKR({
    super.title = '로그인',
    super.username = '이메일',
    super.password = '비밀번호',
    super.loginBtn = '로그인',
    super.findUsername = '아이디 찾기',
    super.findPassword = '비밀번호 찾기',
  });
}

class EmailLoginPageEN extends EmailLoginPage {
  const EmailLoginPageEN({
    super.title = 'Login',
    super.username = 'Email',
    super.password = 'Password',
    super.loginBtn = 'Login',
    super.findUsername = 'Find Email',
    super.findPassword = 'Find password',
  });
}

class EmailCompletePage {
  final String welcome;
  final String emailTitle;
  final String verifyText;
  final String sendAgain;
  final String toHome;

  const EmailCompletePage({
    required this.welcome,
    required this.emailTitle,
    required this.verifyText,
    required this.sendAgain,
    required this.toHome,
  });

  String guideVerify(String email) {
    return '';
  }
}

class EmailCompletePageKR extends EmailCompletePage {
  const EmailCompletePageKR({
    super.welcome = '환영합니다 !',
    super.emailTitle = '이메일 주소',
    super.verifyText = '를 인증해주세요',
    super.sendAgain = '이메일 재발송',
    super.toHome = '홈으로 이동',
  });

  @override
  String guideVerify(String email) {
    return """이메일 주소 인증을 위한 메일이 발송되었습니다.\n\n회원가입 완료를 위한 
이메일 인증을 진행해주세요.

가입 이메일 주소 : $email

이메일 주소를 잘못 입력하신 경우
‘고객센터’ (sosincomp@gmail.com)로
이메일 주소 수정을 요청해 주시기 바랍니다.

이메일을 받지 못하셨나요?""";
  }
}

class EmailCompletePageEN extends EmailCompletePage {
  const EmailCompletePageEN({
    super.welcome = 'Welcome !',
    super.emailTitle = 'Email Address',
    super.verifyText = 'Verification',
    super.sendAgain = 'Send Again',
    super.toHome = 'Move to Home',
  });

  @override
  String guideVerify(String email) {
    return """"An email for verifying your email address has been sent. \n\nPlease proceed with the email verification to complete your registration.

Registered email address: $email

If you entered your email address incorrectly, please request an update by contacting 'Customer Support' at (sosincomp@gmail.com).

Haven't received the email?""";
  }
}

// 나중에 필요하면 - 한국도 제대로 안됨 지금
class PhoneLoginPage {}

class PhoneVerifyPage {}

class MyPageText {
  final String logout;
  final String loginInfo;

  const MyPageText({required this.logout, required this.loginInfo});

  String welcomeText(String name) {
    return '';
  }
}

class MyPageTextKR extends MyPageText {
  const MyPageTextKR({super.logout = '로그아웃', super.loginInfo = '로그인 정보'});

  @override
  String welcomeText(String name) {
    return '안녕하세요, $name님';
  }
}

class MyPageTextEN extends MyPageText {
  const MyPageTextEN({super.logout = 'Logout', super.loginInfo = 'Platform'});

  @override
  String welcomeText(String name) {
    return 'Welcome, $name';
  }
}

class TOCPageText {
  final String termsOfUse;
  final String privacyPolicy;

  final String agreeAll;
  final String agreeAge;
  final String agreeTou;
  final String agreePp;
  final String agreeMarketing;

  final String labelTou;
  final String labelPp;

  const TOCPageText(
      {required this.termsOfUse,
      required this.privacyPolicy,
      required this.agreeAll,
      required this.agreeAge,
      required this.agreeTou,
      required this.agreePp,
      required this.agreeMarketing,
      required this.labelTou,
      required this.labelPp});
}

class TOCPageTextKR extends TOCPageText {
  const TOCPageTextKR({
    super.termsOfUse = TERMS_OF_USE_KR,
    super.privacyPolicy = PRIVACY_POLICY_KR,
    super.agreeAll = '약관 전체 동의',
    super.agreeAge = '(필수) 본인은 만 14세 이상입니다.',
    super.agreeTou = '(필수) 서비스 이용약관 동의',
    super.agreePp = '(필수) 개인정보 수집 및 이용 동의',
    super.agreeMarketing = '(선택) 광고성 정보 수신 동의',
    super.labelTou = '서비스 이용약관',
    super.labelPp = '개인정보 처리방침',
  });
}

class TOCPageTextEN extends TOCPageText {
  const TOCPageTextEN({
    super.termsOfUse = TERMS_OF_USE_EN,
    super.privacyPolicy = PRIVACY_POLICY_EN,
    super.agreeAll = '약관 전체 동의',
    super.agreeAge = '(필수) 본인은 만 14세 이상입니다.',
    super.agreeTou = '(필수) 서비스 이용약관 동의',
    super.agreePp = '(필수) 개인정보 수집 및 이용 동의',
    super.agreeMarketing = '(선택) 광고성 정보 수신 동의',
    super.labelTou = 'Terms of Use',
    super.labelPp = 'Privacy Policy',
  });
}

const TOCPageText TOC_PAGE_KR = TOCPageTextKR();
const TOCPageText TOC_PAGE_EN = TOCPageTextEN();

class GalleryPageText {
  final String formTitle;
  final String formCreateButton;
  final String formAcceptButton;
  final String formDatePicker;

  const GalleryPageText({
    required this.formTitle,
    required this.formCreateButton,
    required this.formAcceptButton,
    required this.formDatePicker,
  });
}

// form 관련된 내용은 form에다가 통합해놔야겟는데
class GalleryPageTextKR extends GalleryPageText {
  const GalleryPageTextKR({
    super.formTitle = '여행 기억하기',
    super.formCreateButton = '추억 남기기',
    super.formAcceptButton = '설정하기',
    super.formDatePicker = '날짜 선택',
  });
}

class GalleryPageTextEN extends GalleryPageText {
  const GalleryPageTextEN(
      {super.formTitle = 'Cherish the Journey',
      super.formCreateButton = 'Capture the Memory',
      super.formAcceptButton = 'Accept',
      super.formDatePicker = 'Pick Date'});
}

class InfoWindowText {
  final String addGallery;
  final String addPin;
  final String deletePin;

  const InfoWindowText({
    required this.addGallery,
    required this.addPin,
    required this.deletePin,
  });
}

class InfoWindowTextKR extends InfoWindowText {
  const InfoWindowTextKR({
    super.addGallery = '사진첩 추가',
    super.addPin = '핀 등록',
    super.deletePin = '핀 제거',
  });
}

class InfoWindowTextEN extends InfoWindowText {
  const InfoWindowTextEN({
    super.addGallery = 'Add Gallery',
    super.addPin = 'Add Pin',
    super.deletePin = 'Delete Pin',
  });
}

class GuideText {
  final AppText appText;
  final EmailSignupText emailSignupText;
  final String searchHint;
  final String pinDefault;
  final BottomNavText bottomNavText;
  final LoginPageText loginPageText;
  final EmailLoginPage emailLoginPage;
  final EmailCompletePage emailCompletePage;
  final TOCPageText tocPageText;

  final MyPageText myPageText;
  final GalleryPageText galleryPageText;
  final InfoWindowText infoWindowText;

  final String okBtnText;
  final String updateText; // 수정 or 편집
  final String deleteText;
  final String filterLabel; // form으로 이동

  // 갤러리 타이틀은 사실 받아서 처리하면되니까

  GuideText({
    required this.appText,
    required this.emailSignupText,
    required this.searchHint,
    required this.pinDefault,
    required this.bottomNavText,
    required this.loginPageText,
    required this.emailLoginPage,
    required this.emailCompletePage,
    required this.tocPageText,
    required this.myPageText,
    required this.galleryPageText,
    required this.infoWindowText,
    required this.okBtnText,
    required this.deleteText,
    required this.updateText,
    required this.filterLabel,
  });
}

class GuideTextKR extends GuideText {
  GuideTextKR({
    super.appText = APP_KR,
    super.emailSignupText = const EmailSignupKR(),
    super.searchHint = '여행할 나라, 도시 검색',
    super.pinDefault = '나의 핀',
    super.bottomNavText = BOTTOM_KR,
    super.loginPageText = LOGIN_KR,
    super.emailLoginPage = const EmailLoginPageKR(),
    super.emailCompletePage = const EmailCompletePageKR(),
    super.tocPageText = TOC_PAGE_KR,
    super.myPageText = const MyPageTextKR(),
    super.galleryPageText = const GalleryPageTextKR(),
    super.infoWindowText = const InfoWindowTextKR(),
    super.okBtnText = '확인',
    super.updateText = '편집',
    super.deleteText = '삭제',
    super.filterLabel = '필터',
  });
}

class GuideTextEN extends GuideText {
  GuideTextEN({
    super.appText = APP_EN,
    super.emailSignupText = const EmailSignupEN(),
    super.searchHint = 'Search for country, city to travel',
    super.pinDefault = 'My Pin',
    super.bottomNavText = BOTTOM_EN,
    super.loginPageText = LOGIN_EN,
    super.emailLoginPage = const EmailLoginPageEN(),
    super.emailCompletePage = const EmailCompletePageEN(),
    super.tocPageText = TOC_PAGE_EN,
    super.myPageText = const MyPageTextEN(),
    super.galleryPageText = const GalleryPageTextEN(),
    super.infoWindowText = const InfoWindowTextEN(),
    super.okBtnText = 'OK',
    super.updateText = 'Edit',
    super.deleteText = 'Delete',
    super.filterLabel = 'Filter',
  });
}

GuideText koGuide = GuideTextKR();
GuideText enGuide = GuideTextEN();

GuideText guides =
    Platform.localeName.split('_')[0] == 'ko' ? koGuide : enGuide;
