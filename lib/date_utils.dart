// ============================================================================
// lib/date_utils.dart
// Domain: Date / Time Utilities
// Contains solution for:
//   - Bài 9: Count working days between two dates, excluding Saturday and Sunday
// ============================================================================

/// Counts the number of working days between [start] and [end], inclusive.
/// Working days are Monday–Friday (no holidays considered).
///
/// If [start] is after [end], they will be swapped to avoid negative loops.
///
/// Implementation notes:
/// - We normalize both dates to their year-month-day (ignoring time-of-day).
/// - Then we iterate from start to end day-by-day and count weekdays.
/// - Complexity: O(n) where n is the number of days in the range.
int countWorkingDays(DateTime start, DateTime end) {
  // Normalize order: ensure start <= end.
  if (start.isAfter(end)) {
    final temp = start;
    start = end;
    end = temp;
  }

  // Normalize to midnight to avoid time-of-day issues.
  var current = DateTime(start.year, start.month, start.day);
  final last = DateTime(end.year, end.month, end.day);

  var count = 0;

  while (!current.isAfter(last)) {
    final weekday = current.weekday; // 1 = Monday, ... 7 = Sunday
    if (weekday >= DateTime.monday && weekday <= DateTime.friday) {
      count++;
    }
    current = current.add(const Duration(days: 1));
  }

  return count;
}
