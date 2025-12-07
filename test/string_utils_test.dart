// ============================================================================
// test/string_utils_test.dart
// Basic unit tests for string utilities.
// In real projects, run with: `dart test`
// ============================================================================

import 'package:test/test.dart';
import 'package:dart_logic_building/string_utils.dart';

void main() {
  group('normalizeFullName', () {
    test('trims and capitalizes correctly', () {
      expect(
        normalizeFullName('  nguYễn   vĂn   A  '),
        equals('Nguyễn Văn A'),
      );
    });
  });

  group('validatePassword', () {
    test('valid strong password', () {
      final result = validatePassword('Abcd1234!');
      expect(result.isValid, isTrue);
      expect(result.errors, isEmpty);
    });

    test('invalid short password', () {
      final result = validatePassword('Ab1!');
      expect(result.isValid, isFalse);
      expect(result.errors, isNotEmpty);
    });
  });

  group('areAnagrams', () {
    test('detects anagrams', () {
      expect(areAnagrams('Listen', 'Silent'), isTrue);
    });

    test('detects non-anagrams', () {
      expect(areAnagrams('Hello', 'World'), isFalse);
    });
  });
}
