class EndClanResponse {
  final String? status;
  final String? userId;

  EndClanResponse({
    this.status,
    this.userId,
  });

  factory EndClanResponse.fromJson(Map<String, dynamic> json) {
    return EndClanResponse(
      status: json['status'] as String?,
      userId: json['user_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'user_id': userId,
      };
}
