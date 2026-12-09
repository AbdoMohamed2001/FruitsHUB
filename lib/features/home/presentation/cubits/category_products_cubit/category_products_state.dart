part of 'category_products_cubit.dart';

class CategoryProductsState {
  final CategoryEntity selected;
  final List<ProductEntity> products;
  final bool isLoading;
  final String? error;

  const CategoryProductsState({
    required this.selected,
    this.products = const [],
    this.isLoading = false,
    this.error,
  });
}
