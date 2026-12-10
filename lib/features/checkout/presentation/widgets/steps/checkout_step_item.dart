import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';

/// One step in the indicator: a check when done, the number otherwise.
class CheckoutStepItem extends StatelessWidget {
  const CheckoutStepItem({
    super.key,
    required this.number,
    required this.label,
    required this.isDone,
    required this.isCurrent,
  });

  final int number;
  final String label;
  final bool isDone;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final active = isDone || isCurrent;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? colors.primary : colors.surfaceContainerHighest,
          ),
          child: isDone
              ? Icon(Icons.check_rounded, size: 14, color: colors.onPrimary)
              : Text(
                  '$number',
                  style: TextStyles.captionStrong.copyWith(
                    color: active ? colors.onPrimary : colors.onSurfaceVariant,
                  ),
                ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                (isCurrent ? TextStyles.label : TextStyles.bodyStrong).copyWith(
              color: active ? colors.onSurface : colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
