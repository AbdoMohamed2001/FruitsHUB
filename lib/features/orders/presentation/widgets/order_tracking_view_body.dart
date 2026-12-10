import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/constants.dart';
import '../../domain/entities/order_entity.dart';
import '../../domain/entities/order_status.dart';
import '../cubits/order_tracking_cubit/order_tracking_cubit.dart';
import 'order_tracking_header_card.dart';
import 'order_tracking_step.dart';

class OrderTrackingViewBody extends StatelessWidget {
  const OrderTrackingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return BlocBuilder<OrderTrackingCubit, OrderEntity>(
      builder: (context, order) {
        final steps = OrderStatus.timeline;
        return ListView(
          padding: const EdgeInsets.fromLTRB(
              kHorizontalPadding, 12, kHorizontalPadding, 24),
          children: [
            OrderTrackingHeaderCard(order: order),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 6),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: colors.outlineVariant),
              ),
              child: Column(
                children: [
                  if (order.status == OrderStatus.cancelled)
                    const OrderTrackingStep(
                      status: OrderStatus.cancelled,
                      isDone: true,
                      isLast: true,
                    )
                  else
                    for (var i = 0; i < steps.length; i++)
                      OrderTrackingStep(
                        status: steps[i],
                        isDone: i <= order.status.step,
                        isLast: i == steps.length - 1,
                        // Only the order date is known; later steps are
                        // dated when they happen.
                        date: i == 0 ? order.createdAt : null,
                      ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
