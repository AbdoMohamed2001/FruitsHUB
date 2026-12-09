part of 'latest_products_cubit.dart';

sealed class LatestProductsState {}

final class LatestProductsLoading extends LatestProductsState {}

final class LatestProductsSuccess extends LatestProductsState {
  final List<ProductEntity> products;
  LatestProductsSuccess(this.products);
}

final class LatestProductsFailure extends LatestProductsState {
  final String message;
  LatestProductsFailure(this.message);
}
