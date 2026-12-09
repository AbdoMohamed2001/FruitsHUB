part of 'all_products_cubit.dart';

class AllProductsState {
  const AllProductsState({
    this.products = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.error,
  });

  final List<ProductEntity> products;
  final bool isLoading;

  /// False once a page came back smaller than the page size.
  final bool hasMore;
  final String? error;

  AllProductsState copyWith({
    List<ProductEntity>? products,
    bool? isLoading,
    bool? hasMore,
    String? error,
  }) =>
      AllProductsState(
        products: products ?? this.products,
        isLoading: isLoading ?? this.isLoading,
        hasMore: hasMore ?? this.hasMore,
        error: error,
      );
}
