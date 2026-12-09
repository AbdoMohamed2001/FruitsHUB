import 'package:equatable/equatable.dart';
import 'package:fruits_app/core/entities/product_entity.dart';

class CartItemEntity extends Equatable {
  final ProductEntity productEntity;
  num count;

  CartItemEntity({required this.productEntity, this.count = 0});

  /// Line total, using the discounted price when the product is on sale.
  num calcTotalPrice() {
    return productEntity.effectivePrice * count;
  }

  num calcTotalWeight() {
    return 1 * count;
  }

  void increaseCount() {
    count++;
  }

  void decreaseCount() {
    count--;
  }

  @override
  List<Object?> get props => [productEntity.uniqueId];
}
