// ============================================================================
// test/list_utils_test.dart
// Basic unit tests for list utilities.
// ============================================================================

import 'package:test/test.dart';
import 'package:dart_logic_building/list_utils.dart';

void main() {
  group('findSecondLargest', () {
    test('finds second largest distinct', () {
      expect(findSecondLargest([3, 1, 4, 4, 2]), equals(3));
    });

    test('throws when not enough distinct values', () {
      expect(() => findSecondLargest([1, 1, 1]), throwsStateError);
    });
  });

  group('moveZerosToEnd', () {
    test('moves zeros to end', () {
      expect(
        moveZerosToEnd([0, 1, 0, 3, 12]),
        equals([1, 3, 12, 0, 0]),
      );
    });
  });

  group('findMissingNumber', () {
    test('finds missing number', () {
      expect(findMissingNumber([1, 2, 4, 5]), equals(3));
    });
  });
}
