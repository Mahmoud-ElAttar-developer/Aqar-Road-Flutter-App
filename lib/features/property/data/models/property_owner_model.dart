class PropertyOwnerModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final String role;
  final DateTime memberSince;
  final String phone;
  final String? whatsappNumber;

  const PropertyOwnerModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.role,
    required this.memberSince,
    required this.phone,
    required this.whatsappNumber,
  });

  factory PropertyOwnerModel.fromJson(Map<String, dynamic> json) {
    return PropertyOwnerModel(
      id: json['id'].toString(),
      name: json['name'],
      avatarUrl: json['avatar_url'],
      role: json['role'],
      memberSince: DateTime.parse(json['member_since']),
      phone: json['phone'],
      whatsappNumber: json['whatsapp_number'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'avatar_url': avatarUrl,
    'role': role,
    'member_since': memberSince.toIso8601String(),
    'phone': phone,
    'whatsapp_number': whatsappNumber,
  };
}
