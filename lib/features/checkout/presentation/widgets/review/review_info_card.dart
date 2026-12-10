import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// "Payment method" / "Shipping address" block with an Edit link.
class ReviewInfoCard extends StatelessWidget {
  const ReviewInfoCard({
    super.key,
    required this.title,
    required this.icon,
    required this.value,
    required this.onEdit,
  });

  final String title;
  final IconData icon;
  final String value;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: TextStyles.title)),
              TextButton.icon(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: Text(S.of(context).edit),
                style: TextButton.styleFrom(
                  foregroundColor: colors.onSurfaceVariant,
                  textStyle: TextStyles.bodyStrong,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Icon(icon, size: 20, color: colors.onSurfaceVariant),
              const SizedBox(width: 10),
              Expanded(
                child: Text(value,
                    style: TextStyles.bodyStrong.copyWith(fontSize: 14)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
