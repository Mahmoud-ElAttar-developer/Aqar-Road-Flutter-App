class ProfileModel {
  final String id;
  final String name;
  final String email;
  final String countryCode;
  final String phone;

  const ProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'].toString(),
      name: json['name'],
      email: json['email'],
      countryCode: json['country_code'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'country_code': countryCode,
    'phone': phone,
  };
}
