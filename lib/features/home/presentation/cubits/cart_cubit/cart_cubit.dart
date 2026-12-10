import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/features/home/domain/entities/cart_entity.dart';
import 'package:fruits_app/features/home/domain/entities/cart_item_entity.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  CartEntity cartEntity = CartEntity(
    cartItems: [],
  );

  /// Adds the product, or increases its quantity if it's already in the cart.
  void addProductToCart(ProductEntity productEntity) {
    try {
      final existing = cartEntity.findCartItem(productEntity);
      if (existing != null) {
        existing.increaseCount();
      } else {
        cartEntity.addCartItemEntity(
          CartItemEntity(productEntity: productEntity, count: 1),
        );
      }
      emit(CartProductAddedSuccess());
    } on Exception catch (e) {
      log('Error while trying to add product to cart in cubit $e');
      emit(CartProductAddedFailure());
    }
  }

  void removeProductFromCart(CartItemEntity cartItem) {
    try {
      cartEntity.removeItemEntity(cartItem);
      emit(CartItemRemovedSuccess());
    } on Exception catch (e) {
      log('Error while trying to remove product from cart in cubit $e');
      emit(CartItemRemovedFailure());
    }
  }

  void increaseProductCount(ProductEntity product) {
    final existing = cartEntity.findCartItem(product);
    if (existing != null) {
      existing.increaseCount();
    } else {
      cartEntity.addCartItemEntity(
        CartItemEntity(productEntity: product, count: 1),
      );
    }
    emit(CartItemUpdated());
  }

  void decreaseProductCount(ProductEntity product) {
    final existing = cartEntity.findCartItem(product);
    if (existing == null) return;
    if (existing.count > 1) {
      existing.decreaseCount();
    } else {
      cartEntity.removeItemEntity(existing);
    }
    emit(CartItemUpdated());
  }

  void updateUi() {
    emit(CartItemUpdated());
  }

  /// Empties the cart (after an order is placed).
  void clearCart() {
    cartEntity.cartItems.clear();
    emit(CartItemUpdated());
  }
}
