import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';

/// One row in a profile section: icon, title, and an optional trailing
/// widget. When [onTap] is set and no [trailing] is given, a chevron is
/// shown (it points the right way in RTL and LTR).
class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.trailing,
    this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final String title;

  /// Short text shown before the chevron, e.g. the current language.
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 19, color: iconColor ?? colors.onSurface),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: TextStyles.textStyle13Bold),
            ),
            if (value != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 4),
                child: Text(
                  value!,
                  style: TextStyles.textStyle13SemiBold
                      .copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            trailing ??
                (onTap != null
                    ? Icon(Icons.chevron_right_rounded,
                        color: colors.onSurfaceVariant)
                    : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
