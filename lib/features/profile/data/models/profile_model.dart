class ProfileModel {
  final String id;
  final String userName;
  final String firstName;
  final String lastName;
  final String email;
  final String countryCode;
  final String phone;
  final String? nationalId;
  final String? imageUrl;

  String get name => '$firstName $lastName'.trim();

  ProfileModel({
    required this.id,
    this.userName = '',
    String? firstName,
    String? lastName,
    String? name,
    required this.email,
    this.countryCode = '+20',
    required this.phone,
    this.nationalId,
    this.imageUrl,
  }) : firstName = firstName ?? (name?.trim().split(' ').first ?? ''),
       lastName =
           lastName ??
           ((name != null && name.trim().split(' ').length > 1)
               ? name.trim().split(' ').sublist(1).join(' ')
               : '');

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final rawPhone = (json['phoneNumber'] ?? '').toString();
    String code = '+20';
    String localPhone = rawPhone;
    if (rawPhone.startsWith('+20')) {
      localPhone = rawPhone.substring(3);
    }

    return ProfileModel(
      id: (json['userId'] ?? json['id'] ?? '').toString(),
      userName: (json['userName'] ?? '').toString(),
      firstName: (json['firstName'] ?? '').toString(),
      lastName: (json['lastName'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      countryCode: code,
      phone: localPhone,
      nationalId: json['nationalId']?.toString(),
      imageUrl: json['imageUrl']?.toString(),
    );
  }
}
