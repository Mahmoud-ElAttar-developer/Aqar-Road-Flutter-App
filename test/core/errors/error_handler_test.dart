import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/errors/error_handler.dart';
import 'package:real_estate_app/core/errors/failures.dart';

void main() {
  group('ErrorHandler', () {
    group('handle()', () {
      test('should return ServerFailure for FormatException', () {
        final result = ErrorHandler.handle(const FormatException());

        expect(result, isA<ServerFailure>());
        expect(
          result.message,
          'The server returned data in an invalid format.',
        );
      });

      test('should return UnknownFailure for unknown errors', () {
        final result = ErrorHandler.handle(Exception('Unexpected error'));

        expect(result, isA<UnknownFailure>());
      });
    });

    group('handleApiError()', () {
      test('should return UnauthorizedFailure for 401', () {
        final result = ErrorHandler.handleApiError(401);

        expect(result, isA<UnauthorizedFailure>());
      });

      test('should return ForbiddenFailure for 403', () {
        final result = ErrorHandler.handleApiError(403);

        expect(result, isA<ForbiddenFailure>());
      });

      test('should return NotFoundFailure for 404', () {
        final result = ErrorHandler.handleApiError(404);

        expect(result, isA<NotFoundFailure>());
      });

      test('should return TimeoutFailure for 408', () {
        final result = ErrorHandler.handleApiError(408);

        expect(result, isA<TimeoutFailure>());
      });

      test('should return ServerFailure for 500', () {
        final result = ErrorHandler.handleApiError(500);

        expect(result, isA<ServerFailure>());
      });

      test('should return UnknownFailure for unknown status codes', () {
        final result = ErrorHandler.handleApiError(418);

        expect(result, isA<UnknownFailure>());
      });

      test('should extract message from API response', () {
        final result = ErrorHandler.handleApiError(401, {
          'message': 'Session expired',
        });

        expect(result.message, 'Session expired');
      });

      test('should use default message when response has no message', () {
        final result = ErrorHandler.handleApiError(401);

        expect(result.message, 'You are not authorized.');
      });
    });
  });
}
