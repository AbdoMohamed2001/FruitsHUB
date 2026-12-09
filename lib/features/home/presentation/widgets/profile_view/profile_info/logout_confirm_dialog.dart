import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_colors.dart';
import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';

/// Returns true when the user confirms logging out.
Future<bool> showLogoutConfirmDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      final colors = context.colors;
      return AlertDialog(
        backgroundColor: colors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: const Icon(Icons.logout_rounded, color: AppColors.sale),
        title: Text(S.of(context).logoutConfirmTitle,
            style: TextStyles.textStyle19Bold),
        content: Text(
          S.of(context).logoutConfirmMessage,
          textAlign: TextAlign.center,
          style: TextStyles.textStyle13SemiBold
              .copyWith(color: colors.onSurfaceVariant),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(S.of(context).cancel,
                style: TextStyles.textStyle13Bold
                    .copyWith(color: colors.onSurface)),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.sale),
            child: Text(S.of(context).logout,
                style:
                    TextStyles.textStyle13Bold.copyWith(color: Colors.white)),
          ),
        ],
      );
    },
  );
  return result ?? false;
}
