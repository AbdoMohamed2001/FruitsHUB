import 'package:flutter/material.dart';

import '../app_colors.dart';
import '../app_theme.dart';
import '../text_styles.dart';

enum AppSnackBarType { success, error, info }

/// The app's floating message ("snack bar"), styled like the rest of the
/// app: a rounded ink pill with a coloured icon and the app font.
///
/// ```dart
/// AppSnackBar.show(context, 'Added to cart',
///     type: AppSnackBarType.success, icon: Icons.shopping_bag_outlined);
/// ```
class AppSnackBar extends StatelessWidget {
  const AppSnackBar({
    super.key,
    required this.message,
    this.type = AppSnackBarType.info,
    this.icon,
  });

  final String message;
  final AppSnackBarType type;

  /// Overrides the default icon for [type].
  final IconData? icon;

  /// Shows the message, replacing any message that is already visible so
  /// quick repeated actions (e.g. adding several items) don't queue up.
  static void show(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
    IconData? icon,
    Duration duration = const Duration(seconds: 2),
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: AppSnackBar(message: message, type: type, icon: icon),
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        dismissDirection: DismissDirection.horizontal,
      ),
    );
  }

  Color get _accent => switch (type) {
        AppSnackBarType.success => AppColors.success,
        AppSnackBarType.error => AppColors.sale,
        AppSnackBarType.info => AppColors.violetLight,
      };

  IconData get _icon =>
      icon ??
      switch (type) {
        AppSnackBarType.success => Icons.check_rounded,
        AppSnackBarType.error => Icons.error_outline_rounded,
        AppSnackBarType.info => Icons.info_outline_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 16, 8),
      decoration: BoxDecoration(
        // Ink in light mode, near-white in dark mode.
        color: colors.primary,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _accent.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(_icon, size: 19, color: _accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.textStyle13SemiBold.copyWith(
                color: colors.onPrimary,
                // SnackBar content doesn't inherit the app font by default.
                fontFamily: Theme.of(context).textTheme.bodyMedium?.fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
