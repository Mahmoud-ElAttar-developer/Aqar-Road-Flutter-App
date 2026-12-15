class ResetPasswordRequestModel {
  final String email;
  final String token;
  final String newPassword;

  const ResetPasswordRequestModel({
    required this.email,
    required this.token,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {'email': email, 'token': token, 'newPassword': newPassword};
  }
}
