import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/utils/backend_endpoints.dart';
import '../../../../core/utils/functions/getCachedUserData.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/repos/orders_repo.dart';
import '../models/order_model.dart';

class OrdersRepoImpl implements OrdersRepo {
  OrdersRepoImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _ordersRef => _firestore
      .collection(BackEndEndPoints.userCollection)
      .doc(getCachedUserData().id)
      .collection(BackEndEndPoints.userOrdersCollection);

  @override
  Stream<List<OrderEntity>> watchUserOrders() {
    return _ordersRef.orderBy('createdAt', descending: true).snapshots().map(
        (snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromJson(doc.data()).toEntity())
            .toList());
  }

  @override
  Stream<OrderEntity?> watchOrder(String orderId) {
    return _ordersRef.doc(orderId).snapshots().map((doc) {
      final data = doc.data();
      return data == null ? null : OrderModel.fromJson(data).toEntity();
    });
  }

  @override
  Future<Either<Failure, void>> addOrder(OrderEntity order) async {
    try {
      await _ordersRef
          .doc(order.orderId)
          .set(OrderModel.fromEntity(order).toJson());
      return right(null);
    } catch (e) {
      log('error in addOrder in orders repo impl $e');
      return left(ServerFailure(message: S.current.somethingWentWrong));
    }
  }

  @override
  String newOrderId() => _ordersRef.doc().id;
}
