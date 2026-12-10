import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/order_entity.dart';

abstract class OrdersRepo {
  /// The signed-in user's orders, newest first. Updates live.
  Stream<List<OrderEntity>> watchUserOrders();

  /// One order, updating live as its status changes (order tracking).
  Stream<OrderEntity?> watchOrder(String orderId);

  /// Saves a new order (call this when checkout finishes).
  Future<Either<Failure, void>> addOrder(OrderEntity order);

  /// A new unique id to use for an order.
  String newOrderId();
}
