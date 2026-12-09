import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../orders/domain/entities/order_item_entity.dart';
import 'order_item_image.dart';

/// Up to 4 product thumbnails, then "+N" for the rest.
class OrderItemsPreview extends StatelessWidget {
  const OrderItemsPreview({super.key, required this.items});

  final List<OrderItemEntity> items;

  static const _maxShown = 4;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shown = items.take(_maxShown).toList();
    final extra = items.length - shown.length;
    return Row(
      children: [
        for (final item in shown)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: OrderItemImage(imageUrl: item.imageUrl, size: 52),
          ),
        if (extra > 0)
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text('+$extra', style: TextStyles.textStyle13Bold),
          ),
      ],
    );
  }
}
