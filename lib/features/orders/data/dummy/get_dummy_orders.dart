import '../../domain/entities/order_entity.dart';
import '../../domain/entities/order_item_entity.dart';
import '../../domain/entities/order_status.dart';

/// Three sample orders (shipped, delivered, cancelled) for checking the
/// orders UI. Shown only in debug mode when the user has no real orders.
List<OrderEntity> getDummyOrders() {
  final now = DateTime.now();
  const image =
      'https://cdn.shopify.com/s/files/1/1004/2585/9394/files/my-11134207-820lb-mthsf5wmnd36c4.jpg';
  const address = 'No. 12, Jalan Ampang, 50450 Kuala Lumpur';

  return [
    OrderEntity(
      orderId: 'sample0a1b2c',
      createdAt: now.subtract(const Duration(days: 1)),
      status: OrderStatus.shipped,
      items: const [
        OrderItemEntity(
          productId: 'reef-aurum-perfume-100ml',
          name: 'Reef Aurum Perfume 100ML',
          imageUrl: image,
          price: 319,
          quantity: 1,
        ),
        OrderItemEntity(
          productId: 'sample-jubah',
          name: 'Classic White Jubah',
          imageUrl: null,
          price: 129,
          quantity: 2,
        ),
      ],
      total: 577,
      shippingAddress: address,
      paymentMethod: 'Credit / debit card',
    ),
    OrderEntity(
      orderId: 'sample3d4e5f',
      createdAt: now.subtract(const Duration(days: 9)),
      status: OrderStatus.delivered,
      items: const [
        OrderItemEntity(
          productId: 'sample-sejadah',
          name: 'Madinah Prayer Mat',
          imageUrl: null,
          price: 39,
          quantity: 3,
        ),
      ],
      total: 117,
      shippingAddress: address,
      paymentMethod: 'Cash on delivery',
    ),
    OrderEntity(
      orderId: 'sample6g7h8i',
      createdAt: now.subtract(const Duration(days: 21)),
      status: OrderStatus.cancelled,
      items: const [
        OrderItemEntity(
          productId: 'sample-kopiah',
          name: 'Kopiah Songkok Black',
          imageUrl: null,
          price: 25,
          quantity: 1,
        ),
      ],
      total: 25,
      shippingAddress: address,
      paymentMethod: 'Online banking (FPX)',
    ),
  ];
}
