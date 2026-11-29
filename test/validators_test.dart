
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  group('Name validation', () {
    test('Rejects an empty name', () {
      expect(validateName(''), isNotNull);
    });

    test('Rejects a name shorter than 3 characters', () {
      expect(validateName('Jo'), isNotNull);
    });

    test('Accepts a valid name', () {
      expect(validateName('Sabrina'), isNull);
    });
  });

  group('Phone validation', () {
    test('Rejects an empty phone number', () {
      expect(validatePhone(''), isNotNull);
    });

    test('Rejects a phone number with letters', () {
      expect(validatePhone('01234abcde'), isNotNull);
    });

    test('Rejects a phone number that is too short', () {
      expect(validatePhone('12345'), isNotNull);
    });

    test('Accepts a valid 10-digit phone number', () {
      expect(validatePhone('0123456789'), isNull);
    });

    test('Accepts a valid 11-digit phone number', () {
      expect(validatePhone('01234567890'), isNull);
    });
  });

  group('Check-in validation', () {
    test('Rejects a null check-in date', () {
      expect(validateCheckIn(null), isNotNull);
    });

    test('Accepts a selected check-in date', () {
      expect(validateCheckIn(DateTime(2026, 12, 1)), isNull);
    });
  });

  group('Hotel policy validation', () {
    test('Rejects when policy is not accepted', () {
      expect(validateAgreement(false), isNotNull);
    });

    test('Accepts when policy is accepted', () {
      expect(validateAgreement(true), isNull);
    });
  });
}
