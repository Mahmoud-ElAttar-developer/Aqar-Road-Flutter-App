class ResendConfirmationRequestModel {
  final String email;

  const ResendConfirmationRequestModel({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}
