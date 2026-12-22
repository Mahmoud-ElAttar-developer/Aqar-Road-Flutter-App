class VerifyResetCodeResponseModel {
  final String token;

  const VerifyResetCodeResponseModel({required this.token});

  factory VerifyResetCodeResponseModel.fromJson(Map<String, dynamic> json) {
    return VerifyResetCodeResponseModel(token: json['token']);
  }

  Map<String, dynamic> toJson() => {'token': token};
}
