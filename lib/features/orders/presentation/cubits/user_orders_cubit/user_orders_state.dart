part of 'user_orders_cubit.dart';

sealed class UserOrdersState {}

final class UserOrdersLoading extends UserOrdersState {}

final class UserOrdersSuccess extends UserOrdersState {
  final List<OrderEntity> orders;

  /// True when these are the debug-only sample orders.
  final bool isSample;

  UserOrdersSuccess(this.orders, {this.isSample = false});
}

final class UserOrdersFailure extends UserOrdersState {
  final String message;
  UserOrdersFailure(this.message);
}
