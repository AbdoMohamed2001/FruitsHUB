import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../orders/domain/entities/order_status.dart';

/// Vertical timeline of the order steps; done steps are filled.
class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final steps = OrderStatus.timeline;
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          _TimelineStep(
            step: steps[i],
            isDone: i <= status.step,
            isCurrent: i == status.step,
            isLast: i == steps.length - 1,
            nextIsDone: i + 1 <= status.step,
          ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.step,
    required this.isDone,
    required this.isCurrent,
    required this.isLast,
    required this.nextIsDone,
  });

  final OrderStatus step;
  final bool isDone;
  final bool isCurrent;
  final bool isLast;
  final bool nextIsDone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final activeColor = colors.primary;
    final idleColor = colors.outline;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Dot + connecting line
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: isDone ? activeColor : colors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone ? activeColor : idleColor,
                      width: 2,
                    ),
                  ),
                  child: isDone
                      ? Icon(Icons.check_rounded,
                          size: 13, color: colors.onPrimary)
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: nextIsDone ? activeColor : idleColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 2, bottom: isLast ? 0 : 16),
              child: Text(
                step.label,
                style: (isCurrent
                        ? TextStyles.textStyle13Bold
                        : TextStyles.textStyle13SemiBold)
                    .copyWith(
                  color: isDone ? colors.onSurface : colors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
