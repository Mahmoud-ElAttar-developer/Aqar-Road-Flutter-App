import 'package:dio/dio.dart';

import 'failures.dart';

class ErrorHandler {
  ErrorHandler._();

  // Handles application and network errors.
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

  // Handles Dio exceptions based on their type.
  static Failure _handleDioException(DioException exception) {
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

    final responseData = exception.response?.data;

    return Failure(
        message: message,
        dioException: exception,
        statusCode: exception.response?.statusCode,
        code: _extractCode(responseData),
    serverMessage: responseMessage,
    fieldErrors: _extractFieldErrors(responseData),);
    }

  // Extracts the stable error code (for example "Auth.RoleNotAllowed").
  static String? _extractCode(Object? responseData) {
    if (responseData is Map) {
      final code = responseData['code'];

      if (code is String && code.trim().isNotEmpty) return code.trim();
    }

    return null;
  }

  // Extracts validation errors: { "Email": ["..."], "Password": ["..."] }.
  static Map<String, List<String>> _extractFieldErrors(Object? responseData) {
    final result = <String, List<String>>{};

    if (responseData is Map && responseData['errors'] is Map) {
      (responseData['errors'] as Map).forEach((key, value) {
        final messages = <String>[];

        if (value is List) {
          for (final item in value) {
            if (item is String && item.trim().isNotEmpty) {
              messages.add(item.trim());
            }
          }
        } else if (value is String && value.trim().isNotEmpty) {
          messages.add(value.trim());
        }

        if (messages.isNotEmpty) result[key.toString()] = messages;
      });
    }

    return result;
  }

  // Extracts an error message from the API response.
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
      // ASP.NET ProblemDetails: `detail` is the readable message.
      final detail = responseData['detail'];

      if (detail is String && detail.trim().isNotEmpty) {
        return detail.trim();
      }

      final title = responseData['title'];

      if (title is String && title.trim().isNotEmpty) {
        return title.trim();
      }
    }

    if (responseData is String &&
    responseData.trim().isNotEmpty &&
    responseData.trim().length <= 200) {
    return responseData.trim();
    }

    return null;
  }
}
