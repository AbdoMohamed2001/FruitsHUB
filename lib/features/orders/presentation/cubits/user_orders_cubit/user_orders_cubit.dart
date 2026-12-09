import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../data/dummy/get_dummy_orders.dart';
import '../../../domain/entities/order_entity.dart';
import '../../../domain/repos/orders_repo.dart';

part 'user_orders_state.dart';

/// Listens to the user's orders in Firestore. In debug mode, when there are
/// no real orders yet, shows 3 sample orders so the UI can be checked.
class UserOrdersCubit extends Cubit<UserOrdersState> {
  UserOrdersCubit(this.ordersRepo) : super(UserOrdersLoading());

  final OrdersRepo ordersRepo;
  StreamSubscription<List<OrderEntity>>? _subscription;

  void watchOrders() {
    emit(UserOrdersLoading());
    _subscription?.cancel();
    _subscription = ordersRepo.watchUserOrders().listen(
      (orders) {
        if (orders.isEmpty && kDebugMode) {
          emit(UserOrdersSuccess(getDummyOrders(), isSample: true));
        } else {
          emit(UserOrdersSuccess(orders));
        }
      },
      onError: (Object error) {
        if (kDebugMode) {
          // e.g. Firestore rules not set up yet: still show the samples.
          emit(UserOrdersSuccess(getDummyOrders(), isSample: true));
        } else {
          emit(UserOrdersFailure(S.current.somethingWentWrong));
        }
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
