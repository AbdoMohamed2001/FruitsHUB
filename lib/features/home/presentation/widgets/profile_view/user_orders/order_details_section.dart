import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';
import '../../../../../orders/domain/entities/order_entity.dart';
import '../../../../../orders/domain/entities/order_status.dart';
import '../../../../../orders/presentation/views/order_tracking_view.dart';
import 'order_info_row.dart';
import 'order_item_row.dart';
import 'order_status_timeline.dart';

/// Expanded part of an order card: timeline, items, address and payment.
class OrderDetailsSection extends StatelessWidget {
  const OrderDetailsSection({super.key, required this.order});

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (order.status != OrderStatus.cancelled) ...[
            OrderStatusTimeline(status: order.status),
            const SizedBox(height: 16),
          ],
          Text(S.of(context).products, style: TextStyles.textStyle13Bold),
          const SizedBox(height: 8),
          for (final item in order.items) OrderItemRow(item: item),
          Divider(height: 24, color: colors.outline.withValues(alpha: 0.4)),
          OrderInfoRow(
            icon: Icons.location_on_outlined,
            label: S.of(context).shippingAddress,
            value: order.shippingAddress,
          ),
          const SizedBox(height: 12),
          OrderInfoRow(
            icon: Icons.payments_outlined,
            label: S.of(context).paymentMethod,
            value: order.paymentMethod,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => OrderTrackingView(order: order)),
            ),
            icon: const Icon(Icons.local_shipping_outlined, size: 18),
            label: Text(S.of(context).trackOrder),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.onSurface,
              minimumSize: const Size(double.infinity, 44),
              shape: const StadiumBorder(),
              side: BorderSide(color: colors.outline, width: 1.2),
              textStyle: TextStyles.label,
            ),
          ),
        ],
      ),
    );
  }
}
