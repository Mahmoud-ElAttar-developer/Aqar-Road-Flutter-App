class LoginRequest {
  final String countryCode;
  final String phone;
  final String password;

  LoginRequest({
    required this.countryCode,
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {'country_code': countryCode, 'phone': phone, 'password': password};
  }
}
