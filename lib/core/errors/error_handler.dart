import 'failures.dart';

class ErrorHandler {
  ErrorHandler._();

  // Handles general application errors.
  static Failure handle(Object error) {
    if (error is FormatException) {
      return const ServerFailure(
        'The server returned data in an invalid format.',
      );
    }

    return const UnknownFailure();
  }

  // Handles API errors using HTTP status codes.
  static Failure handleApiError(int? statusCode, [Object? responseData]) {
    final message = _extractMessage(responseData);

    switch (statusCode) {
      case 400:
      case 422:
        return ValidationFailure(message ?? 'Invalid input data.');

      case 401:
        return UnauthorizedFailure(message ?? 'You are not authorized.');

      case 403:
        return ForbiddenFailure(
          message ?? 'Access to this resource is forbidden.',
        );

      case 404:
        return NotFoundFailure(
          message ?? 'The requested resource was not found.',
        );

      case 408:
      case 504:
        return TimeoutFailure(message ?? 'The request timed out.');

      case 500:
      case 502:
      case 503:
        return ServerFailure(message ?? 'Server error occurred.');

      default:
        return UnknownFailure(message ?? 'An unexpected error occurred.');
    }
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
    }

    if (responseData is String && responseData.trim().isNotEmpty) {
      return responseData.trim();
    }

    return null;
  }
}
