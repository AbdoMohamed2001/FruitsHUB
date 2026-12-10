import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/order_entity.dart';
import '../../../domain/repos/orders_repo.dart';

/// Shows [initial] right away, then follows the order in Firestore so the
/// timeline moves when the status changes. Sample orders (not in
/// Firestore) simply keep their initial data.
class OrderTrackingCubit extends Cubit<OrderEntity> {
  OrderTrackingCubit(this.ordersRepo, OrderEntity initial) : super(initial) {
    _subscription = ordersRepo.watchOrder(initial.orderId).listen(
      (order) {
        if (order != null) emit(order);
      },
      onError: (Object _) {}, // keep showing the last known state
    );
  }

  final OrdersRepo ordersRepo;
  StreamSubscription<OrderEntity?>? _subscription;

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
