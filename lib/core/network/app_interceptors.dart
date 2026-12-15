import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_constants.dart';
import '../services/token_storage.dart';

class AppInterceptors extends Interceptor {
  final TokenStorage _tokenStorage;
  final Dio _refreshDio;
  Dio? _clientDio;

  Future<String?>? _refreshFuture;

  static const String _retriedExtraKey = '_retried';
  static const String _skipAuthExtraKey = 'skipAuth';

  AppInterceptors(
    this._tokenStorage, {
    String baseUrl = ApiConstants.baseUrl,
    Dio? refreshDio,
  }) : _refreshDio =
           refreshDio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: const Duration(seconds: 30),
               receiveTimeout: const Duration(seconds: 30),
               sendTimeout: const Duration(seconds: 30),
               responseType: ResponseType.json,
               headers: {
                 'Content-Type': 'application/json',
                 'Accept': 'application/json',
               },
             ),
           );

  /// Attaches the main Dio instance so retried requests pass through its pipeline.
  void attachDio(Dio dio) {
    _clientDio = dio;
  }

  bool _isAuthEndpoint(String path) {
    return path.endsWith(ApiConstants.loginEndpoint) ||
        path.endsWith(ApiConstants.refreshTokenEndpoint);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final skipAuth =
        options.extra[_skipAuthExtraKey] == true ||
        _isAuthEndpoint(options.path);

    if (!skipAuth) {
      final token = _tokenStorage.getToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    options.headers['Accept'] = 'application/json';

    if (kDebugMode) {
      debugPrint('REQUEST[${options.method}] => PATH: ${options.uri}');

      final safeHeaders = Map<String, dynamic>.from(options.headers);
      safeHeaders.remove('Authorization');

      debugPrint('Headers: $safeHeaders');
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.uri}',
      );
      debugPrint('Data: ${response.data}');
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      debugPrint(
        '❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.uri}',
      );
      debugPrint('Message: ${err.message}');

      if (err.response?.data != null) {
        debugPrint('Error Data: ${err.response?.data}');
      }
    }

    final statusCode = err.response?.statusCode;
    final requestOptions = err.requestOptions;
    final alreadyRetried = requestOptions.extra[_retriedExtraKey] == true;
    final skipAuth =
        requestOptions.extra[_skipAuthExtraKey] == true ||
        _isAuthEndpoint(requestOptions.path);

    if (statusCode == 401 && !skipAuth && !alreadyRetried) {
      final refreshToken = _tokenStorage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        await _tokenStorage.clearTokens();
        super.onError(err, handler);
        return;
      }

      try {
        final newToken = await _getOrRefreshAccessToken();
        if (newToken == null || newToken.isEmpty) {
          super.onError(err, handler);
          return;
        }

        requestOptions.headers['Authorization'] = 'Bearer $newToken';
        requestOptions.extra[_retriedExtraKey] = true;

        final retryDio = _clientDio ?? _refreshDio;
        final retryResponse = await retryDio.fetch<dynamic>(requestOptions);
        handler.resolve(retryResponse);
        return;
      } on DioException catch (retryError) {
        handler.next(retryError);
        return;
      } catch (_) {
        super.onError(err, handler);
        return;
      }
    }

    super.onError(err, handler);
  }

  /// Coalesces concurrent 401 refresh attempts into a single network request.
  Future<String?> _getOrRefreshAccessToken() async {
    if (_refreshFuture != null) {
      return _refreshFuture;
    }

    final future = _performRefresh();
    _refreshFuture = future;

    try {
      return await future;
    } finally {
      _refreshFuture = null;
    }
  }

  Future<String?> _performRefresh() async {
    final refreshToken = _tokenStorage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _tokenStorage.clearTokens();
      return null;
    }

    try {
      final response = await _refreshDio.post<dynamic>(
        ApiConstants.refreshTokenEndpoint,
        data: {'refreshToken': refreshToken},
      );

      final data = response.data;
      if (data is! Map) {
        return null;
      }

      final json = Map<String, dynamic>.from(data);
      final newToken = json['token'] as String?;
      final newRefreshToken = json['refreshToken'] as String?;
      final expiresInMinutes = (json['expiresInMinutes'] as num?)?.toInt();
      final refreshExpiresInDays = (json['refreshTokenExpiresInDays'] as num?)
          ?.toInt();

      if (newToken == null ||
          newToken.isEmpty ||
          newRefreshToken == null ||
          newRefreshToken.isEmpty) {
        return null;
      }

      await _tokenStorage.saveTokens(
        token: newToken,
        refreshToken: newRefreshToken,
        expiresInMinutes: expiresInMinutes,
        refreshTokenExpiresInDays: refreshExpiresInDays,
      );

      return newToken;
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if (status == 400 || status == 401) {
        await _tokenStorage.clearTokens();
      }
      rethrow;
    }
  }
}
