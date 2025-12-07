// ============================================================================
// test/collection_utils_test.dart
// Basic unit tests for collection utilities.
// ============================================================================

import 'package:test/test.dart';
import 'package:dart_logic_building/collection_utils.dart';

void main() {
  group('groupProductsByCategory', () {
    test('groups by category correctly', () {
      final products = [
        Product(name: 'iPhone', category: 'Electronics', price: 999),
        Product(name: 'MacBook', category: 'Electronics', price: 1999),
        Product(name: 'Shirt', category: 'Clothing', price: 49),
      ];

      final grouped = groupProductsByCategory(products);

      expect(grouped['Electronics']!.length, equals(2));
      expect(grouped['Clothing']!.length, equals(1));
    });
  });

  group('intersectionDistinct', () {
    test('computes distinct intersection', () {
      final result = intersectionDistinct([1, 2, 2, 3], [2, 3, 4]);
      expect(result.toSet(), equals({2, 3}));
    });
  });
}
