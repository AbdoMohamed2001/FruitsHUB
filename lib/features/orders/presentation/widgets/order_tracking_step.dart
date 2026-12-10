import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/text_styles.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/order_status.dart';

/// One timeline row: step icon in a circle, connector line, title and date
/// (or "Pending" for steps not reached yet).
class OrderTrackingStep extends StatelessWidget {
  const OrderTrackingStep({
    super.key,
    required this.status,
    required this.isDone,
    required this.isLast,
    this.date,
  });

  final OrderStatus status;
  final bool isDone;
  final bool isLast;
  final DateTime? date;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final subtitle = !isDone
        ? S.of(context).pending
        : date == null
            ? null
            : DateFormat.yMMMd(locale).format(date!);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      isDone ? colors.primary : colors.surfaceContainerHighest,
                ),
                child: Icon(status.icon,
                    size: 20,
                    color: isDone ? colors.onPrimary : colors.onSurfaceVariant),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: isDone ? colors.primary : colors.outline,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 4, bottom: isLast ? 12 : 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    status.label,
                    style: TextStyles.title.copyWith(
                      fontSize: 14,
                      color:
                          isDone ? colors.onSurface : colors.onSurfaceVariant,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: TextStyles.caption
                            .copyWith(color: colors.onSurfaceVariant)),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
