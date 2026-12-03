/// Built-in product categories. Stored in the database by [name], so adding
/// new values is safe; never rename existing ones.
enum ProductCategory {
  electronics('Electronics'),
  mobile('Mobile & Tablets'),
  computers('Computers'),
  appliances('Home Appliances'),
  kitchen('Kitchen'),
  furniture('Furniture'),
  automobile('Automobile'),
  tools('Tools & Hardware'),
  fashion('Fashion & Watches'),
  sports('Sports & Outdoor'),
  other('Other');

  const ProductCategory(this.label);

  final String label;

  static ProductCategory? fromName(String? name) {
    if (name == null) return null;
    for (final c in values) {
      if (c.name == name) return c;
    }
    return ProductCategory.other;
  }
}
