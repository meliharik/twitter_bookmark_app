import 'package:flutter_test/flutter_test.dart';
import 'package:twitter_bookmark_app/core/utils/validators.dart';

void main() {
  group('validateEmail', () {
    test('should return null for valid email', () {
      // arrange
      const email = 'test@example.com';

      // act
      final result = Validators.validateEmail(email);

      // assert
      expect(result, null);
    });

    test('should return error message for empty email', () {
      // arrange
      const email = '';

      // act
      final result = Validators.validateEmail(email);

      // assert
      expect(result, 'Email is required');
    });

    test('should return error message for invalid email format', () {
      // arrange
      const email = 'invalid-email';

      // act
      final result = Validators.validateEmail(email);

      // assert
      expect(result, 'Please enter a valid email address');
    });
  });

  group('validatePassword', () {
    test('should return null for valid password', () {
      // arrange
      const password = 'password123';

      // act
      final result = Validators.validatePassword(password);

      // assert
      expect(result, null);
    });

    test('should return error message for empty password', () {
      // arrange
      const password = '';

      // act
      final result = Validators.validatePassword(password);

      // assert
      expect(result, 'Password is required');
    });

    test('should return error message for short password', () {
      // arrange
      const password = 'short';

      // act
      final result = Validators.validatePassword(password);

      // assert
      expect(result, 'Password must be at least 8 characters');
    });
  });

  group('validateFullName', () {
    test('should return null for valid full name', () {
      // arrange
      const fullName = 'John Doe';

      // act
      final result = Validators.validateFullName(fullName);

      // assert
      expect(result, null);
    });

    test('should return error message for empty full name', () {
      // arrange
      const fullName = '';

      // act
      final result = Validators.validateFullName(fullName);

      // assert
      expect(result, 'Full name is required');
    });

    test('should return error message for short full name', () {
      // arrange
      const fullName = 'A';

      // act
      final result = Validators.validateFullName(fullName);

      // assert
      expect(result, 'Full name must be at least 2 characters');
    });
  });
}
