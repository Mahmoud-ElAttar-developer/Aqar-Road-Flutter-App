class UpdateProfileRequestModel {
  final String name;
  final String email;
  final String countryCode;
  final String phone;

  const UpdateProfileRequestModel({
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'country_code': countryCode,
    'phone': phone,
  };
}