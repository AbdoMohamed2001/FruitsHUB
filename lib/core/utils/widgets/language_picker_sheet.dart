import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../generated/l10n.dart';
import '../../cubits/app_settings_cubit/app_settings_cubit.dart';
import '../app_theme.dart';
import '../text_styles.dart';

class AppLanguage {
  final String code;

  final String nativeName;

  /// Name in English, shown under the native name.
  final String englishName;

  final String shortLabel;

  const AppLanguage(
      this.code, this.nativeName, this.englishName, this.shortLabel);

  static const all = [
    AppLanguage('ar', 'العربية', 'Arabic', 'AR'),
    AppLanguage('en', 'English', 'English', 'EN'),
    AppLanguage('ms', 'Bahasa Melayu', 'Malay', 'MS'),
  ];

  static AppLanguage byCode(String code) =>
      all.firstWhere((l) => l.code == code, orElse: () => all.first);
}

class LanguagePickerSheet extends StatelessWidget {
  const LanguagePickerSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      // The sheet's route is outside the cubit's subtree, so pass it in.
      builder: (_) => BlocProvider.value(
        value: context.read<AppSettingsCubit>(),
        child: const LanguagePickerSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<AppSettingsCubit>();
    final current = cubit.state.locale.languageCode;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context).changeLanguage, style: TextStyles.textStyle19Bold),
          const SizedBox(height: 16),
          for (final language in AppLanguage.all) ...[
            _LanguageTile(
              language: language,
              selected: language.code == current,
              onTap: () {
                cubit.changeLanguage(language.code);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _LanguageTile extends StatelessWidget {
  const _LanguageTile({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: selected ? colors.primary : colors.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // Language code badge
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? colors.onPrimary.withValues(alpha: 0.15)
                      : colors.surface,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  language.shortLabel,
                  style: TextStyles.textStyle13Bold.copyWith(
                    color: selected ? colors.onPrimary : colors.onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      language.nativeName,
                      style: TextStyles.textStyle16Bold.copyWith(
                        color: selected ? colors.onPrimary : colors.onSurface,
                      ),
                    ),
                    if (language.englishName != language.nativeName)
                      Text(
                        language.englishName,
                        style: TextStyles.textStyle11SemiBold.copyWith(
                          color: selected
                              ? colors.onPrimary.withValues(alpha: 0.7)
                              : colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: selected ? 1 : 0,
                child:
                    Icon(Icons.check_circle_rounded, color: colors.onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
