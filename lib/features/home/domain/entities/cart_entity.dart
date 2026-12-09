import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/features/home/domain/entities/cart_item_entity.dart';

class CartEntity {
  final List<CartItemEntity> cartItems;

  CartEntity({required this.cartItems});

  num calcTotalPrice() {
    num totalPrice = 0;
    for (var cartItem in cartItems) {
      totalPrice += cartItem.calcTotalPrice();
    }
    return totalPrice;
  }

  /// Total number of pieces in the cart (sum of all quantities).
  num get totalCount => cartItems.fold<num>(0, (sum, item) => sum + item.count);

  addCartItemEntity(CartItemEntity cartItemEntity) {
    cartItems.add(cartItemEntity);
  }

  removeItemEntity(CartItemEntity cartItemEntity) {
    cartItems.remove(cartItemEntity);
  }

  /// The cart line for [productEntity], or null if it isn't in the cart.
  CartItemEntity? findCartItem(ProductEntity productEntity) {
    for (final cartItem in cartItems) {
      if (cartItem.productEntity.uniqueId == productEntity.uniqueId) {
        return cartItem;
      }
    }
    return null;
  }

  bool isProductExistInCart(ProductEntity productEntity) =>
      findCartItem(productEntity) != null;

  /// The existing cart line, or a new one with count 1 (not yet added).
  CartItemEntity getCartItemEntity(ProductEntity productEntity) =>
      findCartItem(productEntity) ??
      CartItemEntity(productEntity: productEntity, count: 1);
}
