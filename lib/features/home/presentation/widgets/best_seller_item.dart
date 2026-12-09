import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/core/utils/functions/format_price.dart';
import 'package:fruits_app/features/home/presentation/widgets/favourite_button.dart';
import 'package:fruits_app/features/home/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:fruits_app/features/product/presentation/functions/open_product_details.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';

/// Product card used in the best-selling and category grids.
class BestSellerItem extends StatelessWidget {
  const BestSellerItem({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hasDiscount = productEntity.discount > 0 &&
        productEntity.discountedPrice > 0 &&
        productEntity.discountedPrice < productEntity.price;
    final shownPrice =
        hasDiscount ? productEntity.discountedPrice : productEntity.price;

    return GestureDetector(
      onTap: () => openProductDetails(context, productEntity),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colors.outlineVariant, width: 2),
          boxShadow: [
            if (!context.isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image panel. It takes whatever height is left, so the card
            // can't overflow its grid cell.
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ColoredBox(
                      // Product photos have white backgrounds, so keep the
                      // panel white in dark mode too.
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: productEntity.imageUrl == null
                            ? const Icon(Icons.image_outlined,
                                color: Colors.grey)
                            : Image.network(
                                productEntity.imageUrl!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.image_not_supported_outlined,
                                  color: Colors.grey,
                                ),
                              ),
                      ),
                    ),
                    if (hasDiscount)
                      PositionedDirectional(
                        top: 8,
                        start: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.sale,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '-${productEntity.discount}%',
                            style: TextStyles.textStyle11SemiBold
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    PositionedDirectional(
                      top: 6,
                      end: 6,
                      child: FavouriteButton(productEntity: productEntity),
                    ),
                  ],
                ),
              ),
            ),
            // Name, price, add to cart
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(6, 8, 2, 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    // Room for two lines so every card lines up.
                    height: 36,
                    child: Text(
                      productEntity.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                          TextStyles.textStyle13SemiBold.copyWith(height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatPrice(shownPrice),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyles.textStyle16Bold
                                  .copyWith(color: colors.primary),
                            ),
                            if (hasDiscount)
                              Text(
                                formatPrice(productEntity.price),
                                maxLines: 1,
                                style: TextStyles.textStyle11SemiBold.copyWith(
                                  color: colors.onSurfaceVariant,
                                  decoration: TextDecoration.lineThrough,
                                  decorationColor: colors.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                      // Add to cart
                      Material(
                        color: colors.primary,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => context
                              .read<CartCubit>()
                              .addProductToCart(productEntity),
                          child: Padding(
                            padding: const EdgeInsets.all(9),
                            child: Icon(
                              Icons.add_shopping_cart_rounded,
                              size: 18,
                              color: colors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
