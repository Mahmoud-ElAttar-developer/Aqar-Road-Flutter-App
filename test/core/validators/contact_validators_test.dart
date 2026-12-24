import 'package:flutter_test/flutter_test.dart';
import 'package:real_estate_app/core/validators/form_validators.dart';

void main() {
  group('email validation', () {
    test('accepts a valid email address', () {
      expect(FormValidators.validateEmail('person@example.com'), isNull);
    });

    test('rejects malformed email addresses', () {
      expect(FormValidators.validateEmail('not-an-email'), isNotNull);
      expect(FormValidators.validateEmail('person@invalid'), isNotNull);
    });
  });

  group('Egyptian phone validation', () {
    test('accepts valid local and +20-prefixed mobile numbers', () {
      expect(FormValidators.validatePhone('01012345678'), isNull);
      expect(FormValidators.validatePhone('+201012345678'), isNull);
    });

    test('rejects invalid numbers', () {
      expect(FormValidators.validatePhone('12345'), isNotNull);
      expect(FormValidators.validatePhone('010123'), isNotNull);
    });
  });
}
