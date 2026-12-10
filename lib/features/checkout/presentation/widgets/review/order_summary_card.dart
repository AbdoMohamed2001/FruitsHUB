import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/functions/format_price.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// Subtotal + total (no delivery fee is shown).
class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({
    super.key,
    required this.itemsCount,
    required this.total,
  });

  final int itemsCount;
  final num total;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(s.orderSummary, style: TextStyles.title),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text('${s.subtotal} (${s.itemsCount(itemsCount)})',
                    style: TextStyles.body
                        .copyWith(color: colors.onSurfaceVariant)),
              ),
              Text(formatPrice(total), style: TextStyles.bodyStrong),
            ],
          ),
          Divider(height: 24, color: colors.outline.withValues(alpha: 0.4)),
          Row(
            children: [
              Expanded(child: Text(s.total, style: TextStyles.title)),
              Text(formatPrice(total),
                  style: TextStyles.headline.copyWith(color: colors.primary)),
            ],
          ),
        ],
      ),
    );
  }
}
