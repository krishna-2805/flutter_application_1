import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/utils/validators.dart';

void main() {
  group('Email validation', () {
    test('Empty email returns error', () {
      expect(
        Validators.validateEmail(''),
        'Email is required',
      );
    });

    test('Invalid email returns error', () {
      expect(
        Validators.validateEmail('abc'),
        'Enter a valid email address',
      );
    });

    test('Valid email returns null', () {
      expect(
        Validators.validateEmail('test@gmail.com'),
        null,
      );
    });
  });

  group('Password validation', () {
    test('Empty password returns error', () {
      expect(
        Validators.validatePassword(''),
        'Password is required',
      );
    });

    test('Short password returns error', () {
      expect(
        Validators.validatePassword('123'),
        'Password must contain at least 6 characters',
      );
    });

    test('Valid password returns null', () {
      expect(
        Validators.validatePassword('123456'),
        null,
      );
    });
  });
}