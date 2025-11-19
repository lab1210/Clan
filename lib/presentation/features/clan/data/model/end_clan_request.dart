class EndClanRequest {
  final String userId;
  final String clanId;

  EndClanRequest({
    required this.userId,
    required this.clanId,
  });

  EndClanRequest copyWith({
    String? userId,
    String? clanId,
  }) =>
      EndClanRequest(
        userId: userId ?? this.userId,
        clanId: clanId ?? this.clanId,
      );

  factory EndClanRequest.fromJson(Map<String, dynamic> json) => EndClanRequest(
        userId: json["user_id"],
        clanId: json["clan_id"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "clan_id": clanId,
      };
}
