import 'package:flutter/material.dart';
import 'package:fruits_app/core/entities/product_entity.dart';
import 'package:fruits_app/core/utils/functions/format_price.dart';
import 'package:fruits_app/features/product/presentation/functions/open_product_details.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';

class ProductsListViewItem extends StatelessWidget {
  const ProductsListViewItem({super.key, required this.productEntity});
  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final colors = context.colors;
    final cardColor = colors.surface;
    final hasDiscount = productEntity.discount > 0 &&
        productEntity.discountedPrice > 0 &&
        productEntity.discountedPrice < productEntity.price;
    final shownPrice =
        hasDiscount ? productEntity.discountedPrice : productEntity.price;

    return GestureDetector(
      onTap: () => openProductDetails(context, productEntity),
      child: Container(
        width: 130,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: colors.outlineVariant, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with discount badge
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(6),
                    child: productEntity.imageUrl == null
                        ? const Icon(Icons.image_outlined, color: Colors.grey)
                        : Image.network(
                            productEntity.imageUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.image_not_supported_outlined,
                              color: Colors.grey,
                            ),
                          ),
                  ),
                  if (hasDiscount)
                    PositionedDirectional(
                      top: 6,
                      start: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '-${productEntity.discount}%',
                          style: TextStyles.textStyle11SemiBold
                              .copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Name and price
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    // Room for two lines so every card has the same height.
                    height: 36,
                    child: Text(
                      productEntity.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.textStyle13SemiBold.copyWith(
                        height: 1.3,
                        color: isDark ? colors.onSurface : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          formatPrice(shownPrice),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyles.textStyle13Bold
                              .copyWith(color: colors.primary),
                        ),
                      ),
                      if (hasDiscount) ...[
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            formatPrice(productEntity.price),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyles.textStyle11SemiBold.copyWith(
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                      if (!hasDiscount) const Spacer(),
                      if (!hasDiscount)
                        Icon(Icons.arrow_forward_ios,
                            size: 12, color: colors.primary),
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
