import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/functions/format_price.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../orders/domain/entities/order_entity.dart';

/// Item count, total, and the "View details" toggle.
class OrderCardSummary extends StatelessWidget {
  const OrderCardSummary({
    super.key,
    required this.order,
    required this.expanded,
    required this.onToggle,
  });

  final OrderEntity order;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 6, 10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).itemsCount(order.itemsCount),
                  style: TextStyles.textStyle11SemiBold
                      .copyWith(color: colors.onSurfaceVariant),
                ),
                Text(
                  formatPrice(order.total),
                  style: TextStyles.textStyle16Bold
                      .copyWith(color: colors.primary),
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: onToggle,
            iconAlignment: IconAlignment.end,
            icon: AnimatedRotation(
              turns: expanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 250),
              child: Icon(Icons.keyboard_arrow_down_rounded,
                  color: colors.onSurface),
            ),
            label: Text(
              expanded ? S.of(context).hideDetails : S.of(context).viewDetails,
              style:
                  TextStyles.textStyle13Bold.copyWith(color: colors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
