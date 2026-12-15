class AuthResponseModel {
  final String token;
  final int expiresInMinutes;
  final String refreshToken;
  final int refreshTokenExpiresInDays;

  const AuthResponseModel({
    required this.token,
    required this.expiresInMinutes,
    required this.refreshToken,
    required this.refreshTokenExpiresInDays,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      token: json['token'] as String,
      expiresInMinutes: (json['expiresInMinutes'] as num).toInt(),
      refreshToken: json['refreshToken'] as String,
      refreshTokenExpiresInDays: (json['refreshTokenExpiresInDays'] as num)
          .toInt(),
    );
  }

  Map<String, dynamic> toJson() => {
    'token': token,
    'expiresInMinutes': expiresInMinutes,
    'refreshToken': refreshToken,
    'refreshTokenExpiresInDays': refreshTokenExpiresInDays,
  };
}
