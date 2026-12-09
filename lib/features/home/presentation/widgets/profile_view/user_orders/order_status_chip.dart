import 'package:flutter/material.dart';

import '../../../../../../core/utils/text_styles.dart';
import '../../../../../orders/domain/entities/order_status.dart';

/// Coloured pill with the order status.
class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: 13, color: status.color),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyles.textStyle11SemiBold.copyWith(color: status.color),
          ),
        ],
      ),
    );
  }
}
