class ConfirmEmailRequestModel {
  final String email;
  final String token;

  const ConfirmEmailRequestModel({required this.email, required this.token});

  Map<String, dynamic> toJson() => {'email': email, 'token': token};
}
