import 'package:flutter_test/flutter_test.dart';
import 'package:kaneltravelguide_app/core/utils/validators.dart';

void main() {
  group('Validators.requiredField', () {
    test('rejects empty and blank text', () {
      expect(Validators.requiredField('', label: 'Full name'), 'Full name is required.');
      expect(Validators.requiredField('   ', label: 'Full name'), 'Full name is required.');
      expect(Validators.requiredField(null, label: 'Message'), 'Message is required.');
    });

    test('accepts non-empty text', () {
      expect(Validators.requiredField('Karnel', label: 'Full name'), isNull);
    });
  });

  group('Validators.email', () {
    test('requires a value', () {
      expect(Validators.email(''), 'Email is required.');
    });

    test('rejects invalid formats', () {
      for (final bad in ['abc', 'a@b', '@b.co', 'a b@c.co']) {
        expect(Validators.email(bad), 'Please enter a valid email address.', reason: bad);
      }
    });

    test('accepts valid addresses', () {
      expect(Validators.email(' traveler@karnel.com '), isNull);
    });
  });

  group('Validators.phone', () {
    test('allows empty when optional', () {
      expect(Validators.phone(''), isNull);
    });

    test('requires value when required is true', () {
      expect(Validators.phone('', required: true), 'Phone number is required.');
    });

    test('accepts valid phone numbers', () {
      expect(Validators.phone('0912345678'), isNull);
      expect(Validators.phone('+84 912-345-678'), isNull);
    });

    test('rejects invalid phone numbers', () {
      expect(Validators.phone('12ab'), 'Please enter a valid phone number.');
    });
  });

  group('Validators.password & confirmPassword', () {
    test('validates password length and confirmation match', () {
      expect(Validators.password('123'), 'Password must be at least 6 characters.');
      expect(Validators.password('secret123'), isNull);
      expect(Validators.confirmPassword('other', 'secret123'), 'Passwords do not match.');
      expect(Validators.confirmPassword('secret123', 'secret123'), isNull);
    });
  });
}
