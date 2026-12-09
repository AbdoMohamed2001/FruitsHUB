import '../../../home/domain/entities/cart_entity.dart';
import 'order_item_entity.dart';
import 'order_status.dart';

class OrderEntity {
  final String orderId;
  final DateTime createdAt;
  final OrderStatus status;
  final List<OrderItemEntity> items;
  final num total;
  final String shippingAddress;
  final String paymentMethod;

  const OrderEntity({
    required this.orderId,
    required this.createdAt,
    required this.status,
    required this.items,
    required this.total,
    required this.shippingAddress,
    required this.paymentMethod,
  });

  /// Number of pieces in the order.
  int get itemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Short number shown to the user, e.g. "#A1B2C3".
  String get displayNumber {
    final id = orderId.toUpperCase();
    return id.length <= 6 ? id : id.substring(id.length - 6);
  }

  /// Builds a new order from the cart. Call this when checkout finishes,
  /// then save it with `OrdersRepo.addOrder`.
  factory OrderEntity.fromCart({
    required String orderId,
    required CartEntity cart,
    required String shippingAddress,
    required String paymentMethod,
  }) {
    return OrderEntity(
      orderId: orderId,
      createdAt: DateTime.now(),
      status: OrderStatus.placed,
      items: cart.cartItems
          .map((item) => OrderItemEntity(
                productId: item.productEntity.uniqueId,
                name: item.productEntity.name,
                imageUrl: item.productEntity.imageUrl,
                price: item.productEntity.effectivePrice,
                quantity: item.count.toInt(),
              ))
          .toList(),
      total: cart.calcTotalPrice(),
      shippingAddress: shippingAddress,
      paymentMethod: paymentMethod,
    );
  }
}
