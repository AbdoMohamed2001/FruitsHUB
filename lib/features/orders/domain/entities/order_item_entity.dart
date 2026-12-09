/// One product line in an order. Name/image/price are copied at checkout so
/// the order still shows correctly if the product changes later.
class OrderItemEntity {
  final String productId;
  final String name;
  final String? imageUrl;
  final num price;
  final int quantity;

  const OrderItemEntity({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
  });

  num get total => price * quantity;
}
