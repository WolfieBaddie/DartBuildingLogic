// ============================================================================
// lib/string_utils.dart
// Domain: String & Formatting Utilities
// Contains solutions for:
//   - Bài 1: normalize full name
//   - Bài 2: strong password validation
//   - Bài 3: anagram check
// ============================================================================

/// Normalizes a full name string by:
/// - Trimming leading/trailing spaces
/// - Collapsing multiple spaces between words
/// - Lowercasing everything then capitalizing first letter of each word
///
/// Example:
///   "  nguYễn   vĂn   A  " -> "Nguyễn Văn A"
String normalizeFullName(String rawName) {
  // In enterprise code, we validate inputs early and fail fast.
  if (rawName.isEmpty) {
    throw ArgumentError('Name must not be empty.');
  }

  // Remove leading/trailing whitespace.
  final trimmed = rawName.trim();

  // Split on ANY amount of whitespace using RegExp, and remove empty segments.
  final words = trimmed
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .toList();

  // Normalize each word: lowercase then capitalize the first letter.
  final normalizedWords = words.map((word) {
    final lower = word.toLowerCase();
    final first = lower[0].toUpperCase();
    final rest = lower.substring(1);
    return '$first$rest';
  }).toList();

  // Join with a single space between words.
  return normalizedWords.join(' ');
}

/// A richer result object for password validation.
/// This is closer to enterprise style than just returning `bool`.
class PasswordValidationResult {
  final bool isValid;
  final List<String> errors;

  const PasswordValidationResult({
    required this.isValid,
    required this.errors,
  });
}

/// Validates a password according to "strong password" rules:
/// - At least 8 characters
/// - At least one uppercase letter
/// - At least one lowercase letter
/// - At least one digit
/// - At least one special character (!@#$&*~%^()... etc.)
///
/// Returns a [PasswordValidationResult] that indicates whether the password
/// is valid and, if not, which rules failed.
///
/// Note: We keep this function PURE: no printing, no I/O. The caller decides
/// how to show errors to the user.
PasswordValidationResult validatePassword(String password) {
  final errors = <String>[];

  // 1. Minimum length
  if (password.length < 8) {
    errors.add('Password must be at least 8 characters long.');
  }

  // 2. At least one uppercase letter
  if (!password.contains(RegExp(r'[A-Z]'))) {
    errors.add('Password must contain at least one uppercase letter.');
  }

  // 3. At least one lowercase letter
  if (!password.contains(RegExp(r'[a-z]'))) {
    errors.add('Password must contain at least one lowercase letter.');
  }

  // 4. At least one digit
  if (!password.contains(RegExp(r'[0-9]'))) {
    errors.add('Password must contain at least one digit.');
  }

  // 5. At least one special character: anything that is NOT a letter or digit
  //
  // This is much simpler and safer than listing out every possible symbol.
  // It means: "does it contain any non-alphanumeric character?"
  if (!password.contains(RegExp(r'[^A-Za-z0-9]'))) {
    errors.add('Password must contain at least one special character.');
  }

  return PasswordValidationResult(
    isValid: errors.isEmpty,
    errors: errors,
  );
}


/// Convenience wrapper when you only care about true/false.
bool isStrongPassword(String password) => validatePassword(password).isValid;

/// Checks whether two strings are anagrams of each other.
///
/// An anagram means both strings contain the same characters with the same
/// frequencies (ignoring spaces and case).
///
/// Example:
///   "Listen" and "Silent" -> true
bool areAnagrams(String s1, String s2) {
  // Normalize: remove whitespace and lowercase.
  String normalize(String s) =>
      s.replaceAll(RegExp(r'\s+'), '').toLowerCase();

  final n1 = normalize(s1);
  final n2 = normalize(s2);

  if (n1.length != n2.length) return false;

  final chars1 = n1.split('')..sort();
  final chars2 = n2.split('')..sort();

  for (var i = 0; i < chars1.length; i++) {
    if (chars1[i] != chars2[i]) return false;
  }

  return true;
}
