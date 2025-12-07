// ============================================================================
// lib/list_utils.dart
// Domain: List / Array Utilities
// Contains solutions for:
//   - Bài 4: find second largest value (distinct) without using sort()
//   - Bài 5: move zeros to the end of a list
//   - Bài 6: find the missing number in 1..n
// ============================================================================

/// Finds the second largest DISTINCT number in the list without using `sort()`.
///
/// Algorithm:
/// - Traverse once, maintaining `largest` and `secondLargest`.
/// - Update them as you go.
/// - Complexity: O(n) time, O(1) extra space.
///
/// Throws:
/// - [ArgumentError] if the list is null or empty.
/// - [StateError] if the list does not have at least two distinct values.
int findSecondLargest(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('List must not be empty.');
  }

  int? largest;
  int? secondLargest;

  for (final value in numbers) {
    if (largest == null || value > largest) {
      // New largest found: shift previous largest down to secondLargest.
      secondLargest = largest;
      largest = value;
    } else if (value != largest &&
        (secondLargest == null || value > secondLargest)) {
      // Value is between largest and secondLargest (and distinct from largest).
      secondLargest = value;
    }
  }

  if (largest == null || secondLargest == null) {
    throw StateError('List must contain at least two distinct values.');
  }

  return secondLargest;
}

/// Moves all zeros in [numbers] to the end WHILE preserving the order of
/// non-zero elements. Returns a NEW list (does not modify the original).
///
/// Example:
///   [0, 1, 0, 3, 12] -> [1, 3, 12, 0, 0]
List<int> moveZerosToEnd(List<int> numbers) {
  final result = <int>[];
  var zeroCount = 0;

  for (final value in numbers) {
    if (value == 0) {
      zeroCount++;
    } else {
      result.add(value);
    }
  }

  // Append zeros at the end.
  for (var i = 0; i < zeroCount; i++) {
    result.add(0);
  }

  return result;
}

/// Given a list containing numbers from 1 to n with exactly one missing,
/// returns the missing number.
///
/// Example:
///   [1, 2, 4, 5] -> 3  (because n must be 5, missing is 3)
///
/// Algorithm:
/// - n = length(list) + 1
/// - expectedSum = n*(n+1)/2
/// - actualSum = sum(list)
/// - missing = expectedSum - actualSum
///
/// Complexity: O(n) time, O(1) extra space.
int findMissingNumber(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('List must not be empty.');
  }

  final n = numbers.length + 1;
  final expectedSum = n * (n + 1) ~/ 2;
  final actualSum = numbers.fold<int>(0, (sum, value) => sum + value);

  return expectedSum - actualSum;
}
