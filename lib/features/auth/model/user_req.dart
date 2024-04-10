class EmailLoginRequest {
  String emailId;
  String emailPw;

  EmailLoginRequest({required this.emailId, required this.emailPw});

  Map<String, dynamic> toJson() => {
        'email': emailId,
        'password': emailPw,
      };
}
