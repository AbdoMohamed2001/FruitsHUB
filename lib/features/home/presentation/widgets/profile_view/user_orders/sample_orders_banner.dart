import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';

/// Note shown above the debug-only sample orders.
class SampleOrdersBanner extends StatelessWidget {
  const SampleOrdersBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colors.secondary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.science_outlined, size: 18, color: colors.secondary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              S.of(context).sampleOrdersNote,
              style: TextStyles.textStyle11SemiBold
                  .copyWith(color: colors.secondary),
            ),
          ),
        ],
      ),
    );
  }
}
