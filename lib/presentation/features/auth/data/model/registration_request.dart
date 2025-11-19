class RegisterRequest {
  final String fullname;
  final String email;
  final String phone;
  final String password;
  final String promo;

  const RegisterRequest({
    required this.fullname,
    required this.email,
    required this.phone,
    required this.password,
    required this.promo,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) {
    return RegisterRequest(
      fullname: json['fullname'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      promo: json['promo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullname': fullname,
      'email': email,
      'phone': phone,
      'password': password,
      'promo': promo,
    };
  }
}
