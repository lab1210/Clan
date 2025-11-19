class GetMyClanListRequest {
  final String userId;

  GetMyClanListRequest({
    required this.userId,
  });

  GetMyClanListRequest copyWith({
    String? userId,
  }) =>
      GetMyClanListRequest(
        userId: userId ?? this.userId,
      );

  factory GetMyClanListRequest.fromJson(Map<String, dynamic> json) =>
      GetMyClanListRequest(
        userId: json["user_id"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
      };
}
