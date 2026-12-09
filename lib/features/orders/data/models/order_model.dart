import '../../domain/entities/order_entity.dart';
import '../../domain/entities/order_status.dart';
import 'order_item_model.dart';

/// Firestore shape of an order (`users/{uid}/orders/{orderId}`).
class OrderModel {
  final String orderId;
  final String createdAt; // ISO-8601, like the products' createdAt
  final String status;
  final List<OrderItemModel> items;
  final num total;
  final String shippingAddress;
  final String paymentMethod;

  const OrderModel({
    required this.orderId,
    required this.createdAt,
    required this.status,
    required this.items,
    required this.total,
    required this.shippingAddress,
    required this.paymentMethod,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      status: json['status']?.toString() ?? OrderStatus.placed.name,
      items: json['items'] is List
          ? (json['items'] as List)
              .whereType<Map>()
              .map((e) => OrderItemModel.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : [],
      total: (json['total'] as num?) ?? 0,
      shippingAddress: json['shippingAddress']?.toString() ?? '',
      paymentMethod: json['paymentMethod']?.toString() ?? '',
    );
  }

  factory OrderModel.fromEntity(OrderEntity entity) {
    return OrderModel(
      orderId: entity.orderId,
      createdAt: entity.createdAt.toUtc().toIso8601String(),
      status: entity.status.name,
      items: entity.items.map(OrderItemModel.fromEntity).toList(),
      total: entity.total,
      shippingAddress: entity.shippingAddress,
      paymentMethod: entity.paymentMethod,
    );
  }

  OrderEntity toEntity() {
    return OrderEntity(
      orderId: orderId,
      createdAt: DateTime.tryParse(createdAt)?.toLocal() ?? DateTime.now(),
      status: OrderStatus.fromName(status),
      items: items.map((e) => e.toEntity()).toList(),
      total: total,
      shippingAddress: shippingAddress,
      paymentMethod: paymentMethod,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'createdAt': createdAt,
      'status': status,
      'items': items.map((e) => e.toJson()).toList(),
      'total': total,
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
    };
  }
}
