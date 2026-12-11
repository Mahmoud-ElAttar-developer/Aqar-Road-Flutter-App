class VerifyOtpRequestModel {
  final String countryCode;
  final String phone;
  final String code;

  const VerifyOtpRequestModel({
    required this.countryCode,
    required this.phone,
    required this.code,
  });

  Map<String, dynamic> toJson() => {
    'country_code': countryCode,
    'phone': phone,
    'code': code,
  };
}
