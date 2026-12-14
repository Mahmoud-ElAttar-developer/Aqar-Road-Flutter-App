import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../services/token_storage.dart';

class AppInterceptors extends Interceptor {
  final TokenStorage _tokenStorage;

  AppInterceptors(this._tokenStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final skipAuth = options.extra['skipAuth'] == true;

    if (!skipAuth) {
      final token = _tokenStorage.getToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    options.headers['Accept'] = 'application/json';

    if (kDebugMode) {
      debugPrint('➡️ REQUEST[${options.method}] => PATH: ${options.uri}');

      // Do not print Authorization headers or request bodies.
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

    if (err.response?.statusCode == 401) {
      await _tokenStorage.clearTokens();
    }

    super.onError(err, handler);
  }
}
