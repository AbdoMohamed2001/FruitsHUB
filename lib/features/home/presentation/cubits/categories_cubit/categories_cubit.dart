import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/categories/default_categories.dart';
import '../../../domain/entities/category_entity.dart';
import '../../../domain/repos/categories_repo.dart';

/// App-wide list of categories ("All" first). Starts with the built-in list
/// so the chips show instantly, then switches to the Firestore list.
class CategoriesCubit extends Cubit<List<CategoryEntity>> {
  CategoriesCubit(this.categoriesRepo)
      : super(const [CategoryEntity.all, ...kDefaultCategories]);

  final CategoriesRepo categoriesRepo;

  Future<void> load() async {
    final categories = await categoriesRepo.getCategories();
    if (!isClosed) emit([CategoryEntity.all, ...categories]);
  }

  /// Categories without "All".
  List<CategoryEntity> get real => state.where((c) => !c.isAll).toList();

  /// The category whose Firestore id is [id], or null if unknown.
  CategoryEntity? byId(String id) {
    for (final category in state) {
      if (category.id == id) return category;
    }
    return null;
  }
}
