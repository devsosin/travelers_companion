class TokenResponse {
  String status;
  String token;

  TokenResponse({
    required this.status,
    required this.token,
  });

  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      status: json['status'] as String,
      token: json['token'] as String,
    );
  }
}
