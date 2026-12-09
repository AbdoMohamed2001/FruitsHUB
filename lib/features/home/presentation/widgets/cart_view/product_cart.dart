import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/utils/app_theme.dart';
import 'package:fruits_app/core/utils/functions/format_price.dart';
import 'package:fruits_app/features/home/domain/entities/cart_item_entity.dart';
import 'package:fruits_app/features/home/presentation/cubits/cart_cubit/cart_cubit.dart';

import '../../../../../core/utils/text_styles.dart';
import 'counter_widget.dart';

/// One cart line: image, name, unit price, quantity counter, line total.
/// Sizes itself to its content, so long names can't overflow.
class ProductCart extends StatelessWidget {
  const ProductCart({super.key, required this.cartItemEntity});
  final CartItemEntity cartItemEntity;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final product = cartItemEntity.productEntity;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //image
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 80,
              height: 80,
              color: Colors.white,
              padding: const EdgeInsets.all(6),
              child: product.imageUrl == null
                  ? const Icon(Icons.image_outlined, color: Colors.grey)
                  : Image.network(
                      product.imageUrl!,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          //details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.textStyle13Bold.copyWith(height: 1.3),
                ),
                const SizedBox(height: 4),
                Text(
                  formatPrice(product.effectivePrice),
                  style: TextStyles.textStyle13SemiBold
                      .copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 8),
                CounterWidget(product: product),
              ],
            ),
          ),
          const SizedBox(width: 8),
          //delete + line total
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              InkWell(
                customBorder: const CircleBorder(),
                onTap: () => context
                    .read<CartCubit>()
                    .removeProductFromCart(cartItemEntity),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: Icon(Icons.delete_outline_rounded,
                      size: 22, color: colors.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                formatPrice(cartItemEntity.calcTotalPrice()),
                style:
                    TextStyles.textStyle16Bold.copyWith(color: colors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
