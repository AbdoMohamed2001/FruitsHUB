import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/cubits/app_settings_cubit/app_settings_cubit.dart';
import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../core/utils/text_styles.dart';
import '../../../../../../generated/l10n.dart';

/// Theme row with a Light / Dark / System segmented selector.
class ThemeModeTile extends StatelessWidget {
  const ThemeModeTile({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final mode = context.select(
      (AppSettingsCubit cubit) => cubit.state.themeMode,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.contrast_rounded,
                    size: 19, color: colors.onSurface),
              ),
              const SizedBox(width: 12),
              Text(S.of(context).mode, style: TextStyles.textStyle13Bold),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                _ModeOption(
                  icon: Icons.light_mode_outlined,
                  label: S.of(context).themeLight,
                  selected: mode == ThemeMode.light,
                  onTap: () => _set(context, ThemeMode.light),
                ),
                _ModeOption(
                  icon: Icons.dark_mode_outlined,
                  label: S.of(context).themeDark,
                  selected: mode == ThemeMode.dark,
                  onTap: () => _set(context, ThemeMode.dark),
                ),
                _ModeOption(
                  icon: Icons.phone_android_rounded,
                  label: S.of(context).themeSystem,
                  selected: mode == ThemeMode.system,
                  onTap: () => _set(context, ThemeMode.system),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _set(BuildContext context, ThemeMode mode) =>
      context.read<AppSettingsCubit>().setThemeMode(mode);
}

class _ModeOption extends StatelessWidget {
  const _ModeOption({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = selected ? colors.onPrimary : colors.onSurfaceVariant;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: selected ? colors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: foreground),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.textStyle11SemiBold
                      .copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
