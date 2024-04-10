class UserResponse {
  String _id;
  String email;
  String name;

  UserResponse({
    required String id,
    required this.email,
    required this.name,
  }) : _id = id;

  // JSON 데이터를 받아 UserResponse 객체를 생성하는 팩토리 생성자
  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['_id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
    );
  }

  // Getter를 통해 private 필드인 _id에 접근할 수 있는 메서드를 제공
  String get id => _id;
}
