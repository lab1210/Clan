class LoginResponse {
  final String? responseCode;
  final String? message;
  final String? userId;
  final String? username;
  final String? email;
  final String? fullName;
  final String? phone;
  final String? thrift;
  final String? promo;
  final String? refer;
  final String? status;
  final String? tokenType;
  final String? expiresIn;
  final String? accessToken;
  final String? timestamp;

  LoginResponse({
    this.responseCode,
    this.message,
    this.userId,
    this.username,
    this.email,
    this.fullName,
    this.phone,
    this.thrift,
    this.promo,
    this.refer,
    this.status,
    this.tokenType,
    this.expiresIn,
    this.accessToken,
    this.timestamp,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      responseCode: json['responseCode'] as String?,
      message: json['message'] as String?,
      userId: json['user_id'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      thrift: json['thrift'] as String?,
      promo: json['promo'] as String?,
      refer: json['refer'] as String?,
      status: json['status'] as String?,
      tokenType: json['tokenType'] as String?,
      expiresIn: json['expiresIn'] as String?,
      accessToken: json['accessToken'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'responseCode': responseCode,
      'message': message,
      'user_id': userId,
      'username': username,
      'email': email,
      'full_name': fullName,
      'phone': phone,
      'thrift': thrift,
      'promo': promo,
      'refer': refer,
      'status': status,
      'tokenType': tokenType,
      'expiresIn': expiresIn,
      'accessToken': accessToken,
      'timestamp': timestamp,
    };
  }
}
