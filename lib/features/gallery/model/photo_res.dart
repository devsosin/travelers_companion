class PresignedResponse {
  String imageKey;
  String presigned;

  PresignedResponse({
    required this.imageKey,
    required this.presigned,
  });

  factory PresignedResponse.fromJson(Map<String, dynamic> json) {
    return PresignedResponse(
      imageKey: json['image_key'] as String,
      presigned: json['presigned'] as String,
    );
  }
}

class PresignedListResponse {
  List<PresignedResponse> result;

  PresignedListResponse({
    required this.result,
  });

  factory PresignedListResponse.fromJson(List<dynamic> json) {
    return PresignedListResponse(
      result: json.map((e) => PresignedResponse.fromJson(e)).toList(),
    );
  }
}
