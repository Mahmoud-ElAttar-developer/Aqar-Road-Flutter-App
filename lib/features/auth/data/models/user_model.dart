class UserModel {
  final String id;
  final String username;
  final String nationalId;
  final String email;
  final String countryCode;
  final String phone;

  const UserModel({
    required this.id,
    required this.username,
    required this.nationalId,
    required this.email,
    required this.countryCode,
    required this.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      username: json['username'],
      nationalId: json['national_id'],
      email: json['email'],
      countryCode: json['country_code'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'national_id': nationalId,
    'email': email,
    'country_code': countryCode,
    'phone': phone,
  };
}
