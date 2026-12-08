import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';

void main() {
  group('ErrorHandler', () {
    group('handle()', () {
      test('should return Failure for FormatException', () {
        final result = ErrorHandler.handle(const FormatException());

        expect(result, isA<Failure>());
        expect(
          result.message,
          'The server returned data in an invalid format.',
        );
      });

      test('should return Failure for unknown errors', () {
        final result = ErrorHandler.handle(Exception('Unexpected error'));

        expect(result, isA<Failure>());
        expect(result.message, 'An unexpected error occurred.');
      });

      test('should handle connection timeout', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.connectionTimeout,
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'The request timed out.');
        expect(result.dioException, same(exception));
      });

      test('should handle transform timeout', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.transformTimeout,
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'The request timed out.');
      });

      test('should handle connection error', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.connectionError,
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'Please check your internet connection.');
      });

      test('should handle cancelled request', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.cancel,
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'The request was cancelled.');
      });

      test('should extract message from server response', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/'),
            statusCode: 401,
            data: {'message': 'Session expired'},
          ),
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'Session expired');
        expect(result.dioException, same(exception));
      });

      test('should use default message when response has no message', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(path: '/'),
            statusCode: 500,
            data: {},
          ),
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'Server error occurred.');
      });

      test('should handle bad certificate', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.badCertificate,
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'A secure connection could not be established.');
      });

      test('should handle unknown DioException', () {
        final exception = DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.unknown,
          message: 'Unexpected Dio error',
        );

        final result = ErrorHandler.handle(exception);

        expect(result.message, 'Unexpected Dio error');
      });
    });
  });
}
