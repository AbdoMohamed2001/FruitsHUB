import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/repos/products_repos/product_repo.dart';
import '../../../domain/entities/category_entity.dart';

part 'category_products_state.dart';

/// Holds the selected category on the home screen and loads its products
/// from Firestore (`category == selected.id`). "All" loads nothing; the home
/// screen shows its normal sections instead.
class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit(this.productRepo)
      : super(CategoryProductsState(selected: CategoryEntity.all));

  final ProductRepo productRepo;

  /// Simple in-memory cache so switching back to a category is instant.
  final Map<String, List<ProductEntity>> _cache = {};

  Future<void> select(CategoryEntity category) async {
    if (category.isAll) {
      emit(CategoryProductsState(selected: category));
      return;
    }
    final cached = _cache[category.id];
    if (cached != null) {
      emit(CategoryProductsState(selected: category, products: cached));
      return;
    }
    emit(CategoryProductsState(selected: category, isLoading: true));
    final result =
        await productRepo.getProductsByCategory(category: category.id!);
    // Ignore the result if the user already picked another category.
    if (state.selected != category) return;
    result.fold(
      (failure) => emit(
          CategoryProductsState(selected: category, error: failure.message)),
      (products) {
        _cache[category.id!] = products;
        emit(CategoryProductsState(selected: category, products: products));
      },
    );
  }

  void retry() {
    _cache.remove(state.selected.id);
    select(state.selected);
  }
}
