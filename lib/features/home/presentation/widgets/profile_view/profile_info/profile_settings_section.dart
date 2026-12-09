import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import 'language_tile.dart';
import 'notifications_tile.dart';
import 'profile_section.dart';
import 'theme_mode_tile.dart';

/// Notifications, language and theme.
class ProfileSettingsSection extends StatelessWidget {
  const ProfileSettingsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSection(
      title: S.of(context).settings,
      children: const [
        NotificationsTile(),
        LanguageTile(),
        ThemeModeTile(),
      ],
    );
  }
}
