import 'package:flutter/material.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../generated/l10n.dart';

/// Order lifecycle. The first five are the timeline steps, in order.
enum OrderStatus {
  placed,
  accepted,
  shipped,
  outForDelivery,
  delivered,
  cancelled;

  /// Steps shown in the order timeline.
  static const timeline = [
    placed,
    accepted,
    shipped,
    outForDelivery,
    delivered
  ];

  static OrderStatus fromName(String? name) => OrderStatus.values.firstWhere(
        (s) => s.name == name,
        orElse: () => OrderStatus.placed,
      );

  /// Position in [timeline] (-1 for cancelled).
  int get step => timeline.indexOf(this);

  String get label => switch (this) {
        placed => S.current.orderPlaced,
        accepted => S.current.orderAccepted,
        shipped => S.current.orderShipped,
        outForDelivery => S.current.outForDelivery,
        delivered => S.current.delivered,
        cancelled => S.current.cancelled,
      };

  Color get color => switch (this) {
        placed => AppColors.violet,
        accepted => const Color(0xff3E7BFA),
        shipped => const Color(0xffE59A1A),
        outForDelivery => const Color(0xffE5701A),
        delivered => AppColors.success,
        cancelled => AppColors.sale,
      };

  IconData get icon => switch (this) {
        placed => Icons.receipt_long_outlined,
        accepted => Icons.thumb_up_alt_outlined,
        shipped => Icons.inventory_2_outlined,
        outForDelivery => Icons.local_shipping_outlined,
        delivered => Icons.check_circle_outline_rounded,
        cancelled => Icons.cancel_outlined,
      };
}
