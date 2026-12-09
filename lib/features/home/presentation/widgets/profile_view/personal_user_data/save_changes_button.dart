import 'package:flutter/material.dart';
import 'package:fruits_app/generated/l10n.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';

/// Full-width save button pinned to the bottom; shows a spinner while saving.
class SaveChangesButton extends StatelessWidget {
  const SaveChangesButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: isLoading ? null : onPressed,
            child: isLoading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: context.colors.onPrimary,
                    ),
                  )
                : Text(S.of(context).saveChanges,
                    style: TextStyles.textStyle16Bold),
          ),
        ),
      ),
    );
  }
}
