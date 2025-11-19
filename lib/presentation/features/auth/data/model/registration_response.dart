class RegisterResponse {
  final String? status;
  final String? tokenType;
  final String? expiresIn;
  final String? accessToken;
  final RegistrationData? details;

  RegisterResponse({
    this.status,
    this.tokenType,
    this.expiresIn,
    this.accessToken,
    this.details,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      status: json['status'],
      tokenType: json['tokenType'],
      expiresIn: json['expiresIn'],
      accessToken: json['accessToken'],
      details: json['details'] != null
          ? RegistrationData.fromJson(json['details'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'tokenType': tokenType,
      'expiresIn': expiresIn,
      'accessToken': accessToken,
      'details': details?.toJson(),
    };
  }
}

class RegistrationData {
  final String? userId;
  final String? fullName;
  final String? username;
  final String? emailAddress;
  final String? phoneNumber;
  final String? password;
  final String? userKey;
  final String? status;
  final String? openToThrifts;
  final String? verified;
  final String? promoCode;
  final String? refer;

  RegistrationData({
    this.userId,
    this.fullName,
    this.username,
    this.emailAddress,
    this.phoneNumber,
    this.password,
    this.userKey,
    this.status,
    this.openToThrifts,
    this.verified,
    this.promoCode,
    this.refer,
  });

  factory RegistrationData.fromJson(Map<String, dynamic> json) {
    return RegistrationData(
      userId: json['user_id'],
      fullName: json['full_name'],
      username: json['username'],
      emailAddress: json['email_address'],
      phoneNumber: json['phone_number'],
      password: json['password'],
      userKey: json['user_key'],
      status: json['status'],
      openToThrifts: json['open_to_thrifts'],
      verified: json['verified'],
      promoCode: json['promo_code'],
      refer: json['refer'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'full_name': fullName,
      'username': username,
      'email_address': emailAddress,
      'phone_number': phoneNumber,
      'password': password,
      'user_key': userKey,
      'status': status,
      'open_to_thrifts': openToThrifts,
      'verified': verified,
      'promo_code': promoCode,
      'refer': refer,
    };
  }
}
