part of 'offers_cubit.dart';

sealed class OffersState {}

final class OffersLoading extends OffersState {}

final class OffersSuccess extends OffersState {
  final List<ProductEntity> products;
  OffersSuccess(this.products);
}

final class OffersFailure extends OffersState {
  final String message;
  OffersFailure(this.message);
}
