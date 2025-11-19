class StartClanResponse {
  final String? responseCode;
  final String? message;
  final String? clanId;
  final String? token;
  final String? timestamp;

  StartClanResponse({
    this.responseCode,
    this.message,
    this.clanId,
    this.token,
    this.timestamp,
  });

  factory StartClanResponse.fromJson(Map<String, dynamic> json) {
    return StartClanResponse(
      responseCode: json['responseCode'] as String?,
      message: json['message'] as String?,
      clanId: json['clan_id'] as String?,
      token: json['token'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'responseCode': responseCode,
        'message': message,
        'clan_id': clanId,
        'token': token,
        'timestamp': timestamp,
      };
}
