class EmailSignupReq {
  // String id; // backend와 연결해야함
  String? email;
  String phone;
  String name;
  String password;
  String? profileImg;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool marketing;

  EmailSignupReq({
    this.email,
    required this.phone,
    required this.password,
    required this.name,
    this.profileImg,
    this.marketing = true,
  });

  Map<String, dynamic> toJson() => {
        'password': password,
        'email': email,
        'phone': phone,
        'name': name,
        'profileImg': profileImg,
        // DateTime을 ISO8601 문자열로 변환
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
        'marketing': marketing,
      };
}
