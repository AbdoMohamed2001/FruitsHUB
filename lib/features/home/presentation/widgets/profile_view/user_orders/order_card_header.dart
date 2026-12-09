import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../orders/domain/entities/order_entity.dart';
import 'order_status_chip.dart';

/// Order number, date and status.
class OrderCardHeader extends StatelessWidget {
  const OrderCardHeader({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final date = DateFormat.yMMMd(Localizations.localeOf(context).toString())
        .format(order.createdAt);
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(Icons.receipt_long_outlined,
              size: 21, color: colors.onSurface),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).orderNumber(order.displayNumber),
                style: TextStyles.textStyle13Bold,
              ),
              const SizedBox(height: 2),
              Text(
                S.of(context).orderedOn(date),
                style: TextStyles.textStyle11SemiBold
                    .copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        OrderStatusChip(status: order.status),
      ],
    );
  }
}
