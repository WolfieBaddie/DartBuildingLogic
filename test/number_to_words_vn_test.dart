// ============================================================================
// test/number_to_words_vn_test.dart
// Basic unit tests for number_to_words_vn.dart
// ============================================================================

import 'package:test/test.dart';
import 'package:dart_logic_building/number_to_words_vn.dart';

void main() {
  group('convertNumberToVietnameseWords', () {
    test('zero', () {
      expect(convertNumberToVietnameseWords(0), equals('không'));
    });

    test('basic numbers', () {
      expect(convertNumberToVietnameseWords(5), equals('năm'));
      expect(convertNumberToVietnameseWords(15), equals('mười lăm'));
      expect(convertNumberToVietnameseWords(21), equals('hai mươi mốt'));
    });

    test('hundreds and thousands', () {
      expect(
        convertNumberToVietnameseWords(101),
        equals('một trăm lẻ một'),
      );
      expect(
        convertNumberToVietnameseWords(1000000),
        equals('một triệu'),
      );
    });

    test('larger number', () {
      expect(
        convertNumberToVietnameseWords(1250000),
        equals('một triệu hai trăm năm mươi nghìn'),
      );
    });
  });
}
