import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/cubits/products_cubit/products_cubit.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// Rounded search pill on the home/products screens. Tapping it opens the
/// search screen.
class DisabledSearchBar extends StatelessWidget {
  const DisabledSearchBar({
    super.key,
    this.onChanged,
    this.enabled = false,
  });
  final void Function(String?)? onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/search',
            arguments: context.read<ProductsCubit>());
      },
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colors.outlineVariant, width: 1.5),
          boxShadow: [
            if (!context.isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded,
                size: 22, color: colors.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                S.of(context).searchHint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyles.textStyle13SemiBold
                    .copyWith(color: colors.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
