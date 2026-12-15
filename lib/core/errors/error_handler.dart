import 'package:dio/dio.dart';

import 'failures.dart';

class ErrorHandler {
  ErrorHandler._();

  static Failure handle(Object error) {
    if (error is DioException) {
      return _handleDioException(error);
    }

    if (error is FormatException) {
      return const Failure(
        message: 'The server returned data in an invalid format.',
      );
    }

    return const Failure(message: 'An unexpected error occurred.');
  }

  static Failure _handleDioException(DioException exception) {
    final statusCode = exception.response?.statusCode;
    final path = exception.requestOptions.path.toLowerCase();

    // Handle invalid OTP during password reset.
    if (statusCode == 400 && path.endsWith('/api/auth/reset-password')) {
      return Failure(
        message: 'يرجى التحقق من رمز التحقق (OTP).',
        dioException: exception,
      );
    }

    final responseMessage = _extractMessage(exception.response?.data);

    String message;

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        message = 'The request timed out.';
        break;

      case DioExceptionType.connectionError:
        message = 'Please check your internet connection.';
        break;

      case DioExceptionType.badResponse:
        message = responseMessage ?? 'Server error occurred.';
        break;

      case DioExceptionType.cancel:
        message = 'The request was cancelled.';
        break;

      case DioExceptionType.badCertificate:
        message = 'A secure connection could not be established.';
        break;

      case DioExceptionType.unknown:
        message = exception.message ?? 'An unexpected error occurred.';
        break;
    }

    return Failure(message: message, dioException: exception);
  }

  static String? _extractMessage(Object? responseData) {
    if (responseData is Map) {
      final message = responseData['message'];

      if (message is String && message.trim().isNotEmpty) {
        return message.trim();
      }

      final error = responseData['error'];

      if (error is String && error.trim().isNotEmpty) {
        return error.trim();
      }
    }

    if (responseData is String && responseData.trim().isNotEmpty) {
      return responseData.trim();
    }

    return null;
  }
}
