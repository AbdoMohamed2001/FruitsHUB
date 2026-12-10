import '../entities/category_entity.dart';

abstract class CategoriesRepo {
  /// Active categories sorted by `order`. Never throws: falls back to the
  /// built-in list when Firestore can't be reached.
  Future<List<CategoryEntity>> getCategories();
}
