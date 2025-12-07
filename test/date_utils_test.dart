// ============================================================================
// test/date_utils_test.dart
// Basic unit tests for date utilities.
// ============================================================================

import 'package:test/test.dart';
import 'package:dart_logic_building/date_utils.dart';

void main() {
  group('countWorkingDays', () {
    test('counts Monday to Friday correctly', () {
      // Monday to Sunday -> 5 working days.
      final start = DateTime(2025, 12, 1); // Monday
      final end = DateTime(2025, 12, 7);   // Sunday
      expect(countWorkingDays(start, end), equals(5));
    });

    test('handles reversed dates', () {
      final start = DateTime(2025, 12, 7); // Sunday
      final end = DateTime(2025, 12, 1);   // Monday
      expect(countWorkingDays(start, end), equals(5));
    });
  });
}
