class RegisterRequest {
  final String username;
  final String nationalId;
  final String email;
  final String countryCode;
  final String phone;
  final String password;

  RegisterRequest({
    required this.username,
    required this.nationalId,
    required this.email,
    required this.countryCode,
    required this.phone,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'national_id': nationalId,
      'email': email,
      'country_code': countryCode,
      'phone': phone,
      'password': password,
    };
  }
}
