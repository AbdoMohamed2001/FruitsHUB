import 'package:flutter/material.dart';
import 'package:fruits_app/features/home/domain/entities/cart_item_entity.dart';
import 'package:fruits_app/features/home/presentation/widgets/cart_view/product_cart.dart';

class CartViewListView extends StatelessWidget {
  const CartViewListView({super.key, required this.cartItems});
  final List<CartItemEntity> cartItems;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        // Bottom padding keeps the last item clear of the pay button.
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 140),
        itemBuilder: (_, i) => ProductCart(
          // Key by product so Flutter doesn't mix up rows when one is removed.
          key: ValueKey(cartItems[i].productEntity.uniqueId),
          cartItemEntity: cartItems[i],
        ),
        separatorBuilder: (_, i) => const SizedBox(height: 10),
        itemCount: cartItems.length,
      ),
    );
  }
}
