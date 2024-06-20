enum LoginPlatform {
  email, // 자체 로그인 - 이메일
  phone, // 자체 로그인 - 핸드폰

  naver,
  google,

  // facebook,
  // kakao,
  // apple,

  none, // logout
}

LoginPlatform toLoginPlatform(String v) {
  switch (v) {
    // 반환받은거 확인 필요
    case "email":
      return LoginPlatform.email;
    case "naver":
      return LoginPlatform.naver;
    case "google":
      return LoginPlatform.google;
    default:
      return LoginPlatform.none;
  }
}

String fromLoginPlatform(LoginPlatform p) {
  switch (p) {
    case LoginPlatform.email:
      return "email";
    case LoginPlatform.naver:
      return "naver";
    case LoginPlatform.google:
      return "google";
    case LoginPlatform.none:
      return "none";
    default:
      return "";
  }
}
