// ============================================================================
// lib/number_to_words_vn.dart
// Domain: Numeric -> Vietnamese words conversion
// Contains solution for:
//   - Bài 10: Convert number < 1,000,000,000 into Vietnamese words
//
// Note: Vietnamese number reading rules are quite rich. This implementation
// aims for a clear, maintainable algorithm ("good enough" for most exercises).
// In enterprise apps we would localize and verify with domain experts.
// ============================================================================

/// Converts a non-negative integer less than 1,000,000,000 into Vietnamese
/// words (without the currency unit).
///
/// Examples (approximate spelling):
///   0            -> "không"
///   5            -> "năm"
///   15           -> "mười lăm"
///   21           -> "hai mươi mốt"
///   101          -> "một trăm lẻ một"
///   1000000      -> "một triệu"
///   1250000      -> "một triệu hai trăm năm mươi nghìn"
String convertNumberToVietnameseWords(int number) {
  if (number < 0 || number >= 1000000000) {
    throw ArgumentError('Number must be between 0 and 999,999,999.');
  }

  if (number == 0) {
    return 'không';
  }

  // Words for digits 0-9.
  const units = [
    'không',
    'một',
    'hai',
    'ba',
    'bốn',
    'năm',
    'sáu',
    'bảy',
    'tám',
    'chín',
  ];

  // Helper to read a 3-digit block (0..999).
  String readThreeDigits(int n, {bool isFirstGroup = false}) {
    final hundred = n ~/ 100;
    final ten = (n % 100) ~/ 10;
    final unit = n % 10;

    final parts = <String>[];

    // Hundreds place.
    if (hundred > 0) {
      parts.add('${units[hundred]} trăm');
    } else if (!isFirstGroup && (ten > 0 || unit > 0)) {
      // In middle groups, if there is no hundred but we do have tens or units,
      // many people say "không trăm". For simplicity, we omit it here
      // to keep the reading shorter:
      //   e.g. 1,005 -> "... một nghìn năm" instead of "... một nghìn không trăm lẻ năm".
    }

    // Tens and units.
    if (ten > 1) {
      // 20, 30, ..., 90
      parts.add('${units[ten]} mươi');

      if (unit == 1) {
        // e.g. 21 -> "hai mươi mốt"
        parts.add('mốt');
      } else if (unit == 4) {
        // often "bốn" is kept, "tư" is another variant
        parts.add('bốn');
      } else if (unit == 5) {
        // e.g. 25 -> "hai mươi lăm"
        parts.add('lăm');
      } else if (unit > 0) {
        // 2,3,6,7,8,9
        parts.add(units[unit]);
      }
      // unit == 0 => nothing more
    } else if (ten == 1) {
      // e.g. 10..19: "mười", "mười một", "mười lăm"
      parts.add('mười');

      if (unit == 5) {
        parts.add('lăm');
      } else if (unit > 0) {
        parts.add(units[unit]);
      }
    } else {
      // ten == 0
      if (unit > 0) {
        if (hundred > 0) {
          // e.g. 105 -> "một trăm lẻ năm"
          parts.add('lẻ');
        }
        parts.add(units[unit]);
      }
    }

    return parts.join(' ');
  }

  // Split the number into groups of 3 digits from right to left.
  //   e.g. 123456789 -> [123, 456, 789]
  final groups = <int>[];
  var temp = number;
  while (temp > 0) {
    groups.add(temp % 1000);
    temp ~/= 1000;
  }
  // groups[0] = lowest (units), groups[1] = thousands, groups[2] = millions.

  const groupUnits = ['', 'nghìn', 'triệu']; // up to < 1 tỷ

  final parts = <String>[];

  for (var i = groups.length - 1; i >= 0; i--) {
    final groupValue = groups[i];
    if (groupValue == 0) {
      // Skip empty groups (e.g. 1,000,005 -> an internal 0 group).
      continue;
    }

    final isFirstGroup = i == groups.length - 1;
    final groupWords =
        readThreeDigits(groupValue, isFirstGroup: isFirstGroup);

    final unitLabel = groupUnits[i];
    if (unitLabel.isNotEmpty) {
      parts.add('$groupWords $unitLabel');
    } else {
      parts.add(groupWords);
    }
  }

  // Join all parts and normalize spaces.
  final result = parts.join(' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  return result;
}
