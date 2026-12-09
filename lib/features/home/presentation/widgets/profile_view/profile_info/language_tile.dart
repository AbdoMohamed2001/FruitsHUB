import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/cubits/app_settings_cubit/app_settings_cubit.dart';
import '../../../../../../core/utils/widgets/language_picker_sheet.dart';
import '../../../../../../generated/l10n.dart';
import 'profile_tile.dart';

/// Shows the current language; opens the language sheet.
class LanguageTile extends StatelessWidget {
  const LanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    final code = context.select(
      (AppSettingsCubit cubit) => cubit.state.locale.languageCode,
    );
    return ProfileTile(
      icon: Icons.language_rounded,
      title: S.of(context).language,
      value: AppLanguage.byCode(code).nativeName,
      onTap: () => LanguagePickerSheet.show(context),
    );
  }
}
