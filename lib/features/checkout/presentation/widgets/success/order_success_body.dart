import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/constants.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../core/utils/widgets/custom_button.dart';
import '../../../../../generated/l10n.dart';
import '../../../../orders/domain/entities/order_entity.dart';
import '../../../../orders/presentation/views/order_tracking_view.dart';
import 'success_badge.dart';

/// Check badge, "Order placed successfully!", order number, and the
/// Track order / Home actions.
class OrderSuccessBody extends StatelessWidget {
  const OrderSuccessBody({super.key, required this.order});

  final OrderEntity order;

  void _goHome(BuildContext context) =>
      Navigator.popUntil(context, (route) => route.isFirst);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goHome(context);
      },
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          child: Column(
            children: [
              const Spacer(),
              const SuccessBadge(),
              const SizedBox(height: 20),
              Text(s.orderSuccess,
                  textAlign: TextAlign.center, style: TextStyles.headline),
              const SizedBox(height: 6),
              Text(
                s.orderNumber(order.displayNumber),
                style: TextStyles.body
                    .copyWith(color: context.colors.onSurfaceVariant),
              ),
              const Spacer(),
              CustomButton(
                text: s.trackOrder,
                icon: Icons.local_shipping_outlined,
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderTrackingView(order: order),
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _goHome(context),
                child: Text(s.home,
                    style: TextStyles.label
                        .copyWith(color: context.colors.onSurface)),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
