import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/functions/format_price.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../orders/domain/entities/order_item_entity.dart';
import 'order_item_image.dart';

/// Product line inside the order details: image, name, quantity, total.
class OrderItemRow extends StatelessWidget {
  const OrderItemRow({super.key, required this.item});

  final OrderItemEntity item;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          OrderItemImage(imageUrl: item.imageUrl, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.textStyle13SemiBold,
                ),
                Text(
                  S.of(context).quantityShort(item.quantity),
                  style: TextStyles.textStyle11SemiBold
                      .copyWith(color: colors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Text(formatPrice(item.total), style: TextStyles.textStyle13Bold),
        ],
      ),
    );
  }
}
