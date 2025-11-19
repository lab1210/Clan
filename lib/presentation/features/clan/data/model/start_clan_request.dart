class StartClanRequest {
  final String userId;
  final String clanId;

  StartClanRequest({
    required this.userId,
    required this.clanId,
  });

  StartClanRequest copyWith({
    String? userId,
    String? clanId,
  }) =>
      StartClanRequest(
        userId: userId ?? this.userId,
        clanId: clanId ?? this.clanId,
      );

  factory StartClanRequest.fromJson(Map<String, dynamic> json) =>
      StartClanRequest(
        userId: json["user_id"],
        clanId: json["clan_id"],
      );

  Map<String, dynamic> toJson() => {
        "user_id": userId,
        "clan_id": clanId,
      };
}
