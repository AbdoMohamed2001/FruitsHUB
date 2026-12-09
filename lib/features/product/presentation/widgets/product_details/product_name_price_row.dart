import 'package:flutter/material.dart';

import '../../../../../core/entities/product_entity.dart';
import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/functions/format_price.dart';
import '../../../../../core/utils/text_styles.dart';

/// Product name on the start side; old (struck) and current price on the end.
class ProductNamePriceRow extends StatelessWidget {
  const ProductNamePriceRow({super.key, required this.product});

  final ProductEntity product;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            product.name,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.textStyle19Bold.copyWith(height: 1.3),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (product.hasDiscount)
              Text(
                formatPrice(product.price),
                style: TextStyles.textStyle13SemiBold.copyWith(
                  color: colors.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: colors.onSurfaceVariant,
                ),
              ),
            Text(
              formatPrice(product.effectivePrice),
              style: TextStyles.textStyle23Bold,
            ),
          ],
        ),
      ],
    );
  }
}
