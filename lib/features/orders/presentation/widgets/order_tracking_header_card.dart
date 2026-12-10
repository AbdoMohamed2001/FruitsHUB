import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/functions/format_price.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/order_entity.dart';

/// Order number, date, number of items and total.
class OrderTrackingHeaderCard extends StatelessWidget {
  const OrderTrackingHeaderCard({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.inventory_2_outlined, color: colors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.orderNumber(order.displayNumber),
                    style: TextStyles.title),
                const SizedBox(height: 2),
                Text(
                  s.orderedOn(DateFormat.yMMMd(locale).format(order.createdAt)),
                  style: TextStyles.caption
                      .copyWith(color: colors.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(s.itemsCount(order.itemsCount),
                        style: TextStyles.body
                            .copyWith(color: colors.onSurfaceVariant)),
                    const Spacer(),
                    Text(formatPrice(order.total), style: TextStyles.label),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
