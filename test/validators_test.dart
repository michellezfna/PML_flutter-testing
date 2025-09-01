import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/utils/validators.dart';

void main() {
  group('Email Validator', () {
    test('Empty email should return error', () {
      expect(validateEmail(''), 'Email cannot be empty');
    });

    test('Invalid email should return error', () {
      expect(validateEmail('example.com'), 'Invalid email format');
    });

    test('Valid email should return null', () {
      expect(validateEmail('test@example.com'), null);
    });
  });

  group('Password Validator', () {
    test('Empty password should return error', () {
      expect(validatePassword(''), 'Password cannot be empty');
    });

    test('Short password should return error', () {
      expect(validatePassword('123'), 'Password must be at least 6 characters');
    });

    test('Valid password should return null', () {
      expect(validatePassword('123456'), null);
    });
  });
}
