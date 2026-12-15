class UpdateProfileRequestModel {
  final String name;
  final String email;
  final String countryCode;
  final String phone;
  final String? nationalId;

  const UpdateProfileRequestModel({
    required this.name,
    required this.email,
    required this.countryCode,
    required this.phone,
    this.nationalId,
  });

  Map<String, dynamic> toJson() {
    final parts = name.trim().split(' ');
    final firstName = parts.isNotEmpty ? parts.first : '';
    final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : firstName;

    return {
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': '$countryCode$phone'.trim(),
      'nationalId': nationalId,
    };
  }
}
