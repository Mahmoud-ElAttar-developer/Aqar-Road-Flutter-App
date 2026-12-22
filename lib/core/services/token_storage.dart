import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  final SharedPreferences _prefs;

  TokenStorage(this._prefs);

  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _tokenExpiresAtKey = 'auth_token_expires_at';
  static const String _refreshTokenExpiresAtKey = 'refresh_token_expires_at';

  Future<void> saveToken(String token) async {
    await _prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    await _prefs.setString(_refreshTokenKey, refreshToken);
  }

  String? getRefreshToken() {
    return _prefs.getString(_refreshTokenKey);
  }

  Future<void> saveTokens({
    required String token,
    required String refreshToken,
    int? expiresInMinutes,
    int? refreshTokenExpiresInDays,
  }) async {
    await _prefs.setString(_tokenKey, token);
    await _prefs.setString(_refreshTokenKey, refreshToken);

    final now = DateTime.now();

    if (expiresInMinutes != null) {
      final expiresAt = now.add(Duration(minutes: expiresInMinutes));

      await _prefs.setInt(_tokenExpiresAtKey, expiresAt.millisecondsSinceEpoch);
    } else {
      await _prefs.remove(_tokenExpiresAtKey);
    }

    if (refreshTokenExpiresInDays != null) {
      final refreshExpiresAt = now.add(
        Duration(days: refreshTokenExpiresInDays),
      );

      await _prefs.setInt(
        _refreshTokenExpiresAtKey,
        refreshExpiresAt.millisecondsSinceEpoch,
      );
    } else {
      await _prefs.remove(_refreshTokenExpiresAtKey);
    }
  }

  DateTime? getTokenExpiresAt() {
    final millis = _prefs.getInt(_tokenExpiresAtKey);

    if (millis == null) return null;

    return DateTime.fromMillisecondsSinceEpoch(millis);
  }

  DateTime? getRefreshTokenExpiresAt() {
    final millis = _prefs.getInt(_refreshTokenExpiresAtKey);

    if (millis == null) return null;

    return DateTime.fromMillisecondsSinceEpoch(millis);
  }

  bool isTokenExpired() {
    final expiresAt = getTokenExpiresAt();

    if (expiresAt == null) return false;

    return !DateTime.now().isBefore(expiresAt);
  }

  bool isRefreshTokenExpired() {
    final expiresAt = getRefreshTokenExpiresAt();

    if (expiresAt == null) return false;

    return !DateTime.now().isBefore(expiresAt);
  }

  bool hasToken() {
    final token = getToken();

    return token != null && token.isNotEmpty;
  }

  bool hasRefreshToken() {
    final refreshToken = getRefreshToken();

    return refreshToken != null && refreshToken.isNotEmpty;
  }

  Future<void> clearTokens() async {
    await _prefs.remove(_tokenKey);
    await _prefs.remove(_refreshTokenKey);
    await _prefs.remove(_tokenExpiresAtKey);
    await _prefs.remove(_refreshTokenExpiresAtKey);
  }
}
