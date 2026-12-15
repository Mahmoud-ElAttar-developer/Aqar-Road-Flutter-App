import 'package:dio/dio.dart';

class Failure {
  final String message;
  final DioException? dioException;
  final int? statusCode;
  final String? code;
  final String? serverMessage;
  final Map<String, List<String>> fieldErrors;

  const Failure({
    required this.message,
    this.dioException,
    this.statusCode,
    this.code,
    this.serverMessage,
    this.fieldErrors = const {},
  });
  bool get isConnectionError {
    switch (dioException?.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return true;
      case DioExceptionType.unknown:
        return dioException?.error.toString().contains('SocketException') ??
            false;
      default:
        return false;
    }
  }
}
