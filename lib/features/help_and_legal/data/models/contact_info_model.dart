class ContactInfoModel {
  final String whatsapp;
  final String phone;
  final String email;

  const ContactInfoModel({
    required this.whatsapp,
    required this.phone,
    required this.email,
  });

  factory ContactInfoModel.fromJson(Map<String, dynamic> json) {
    return ContactInfoModel(
      whatsapp: json['whatsapp'],
      phone: json['phone'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() => {
    'whatsapp': whatsapp,
    'phone': phone,
    'email': email,
  };
}
