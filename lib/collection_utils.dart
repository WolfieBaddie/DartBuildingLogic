// ============================================================================
// lib/collection_utils.dart
// Domain: Map / Set / Collection transformations
// Contains solutions for:
//   - Bài 7: group products by category using Map<String, List<Product>>
//   - Bài 8: find intersection of two int lists using Set
// ============================================================================

class Product {
  final String name;
  final String category;
  final double price;

  const Product({
    required this.name,
    required this.category,
    required this.price,
  });

  @override
  String toString() => 'Product(name: $name, category: $category, price: $price)';
}

/// Groups a list of [Product] by their category.
///
/// Returns:
///   Map<String, List<Product>> where:
///     - key   = category name
///     - value = list of products in that category.
///
/// We use `putIfAbsent` to keep the code concise and safe.
Map<String, List<Product>> groupProductsByCategory(List<Product> products) {
  final Map<String, List<Product>> grouped = {};

  for (final product in products) {
    grouped.putIfAbsent(product.category, () => <Product>[]).add(product);
  }

  return grouped;
}

/// Returns the intersection of two integer lists as a list of DISTINCT values.
///
/// Implementation:
/// - Convert both lists to `Set<int>`
/// - Use `set1.intersection(set2)`
/// - Return the result as a list
///
/// Complexity: O(n + m) time, O(n + m) space.
List<int> intersectionDistinct(List<int> list1, List<int> list2) {
  final set1 = list1.toSet();
  final set2 = list2.toSet();

  final intersection = set1.intersection(set2);
  return intersection.toList();
}
