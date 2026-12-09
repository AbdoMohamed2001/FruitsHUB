import 'package:flutter/material.dart';
import 'package:fruits_app/core/utils/constants.dart';
import 'package:fruits_app/core/utils/text_styles.dart';

import '../../../../../../generated/l10n.dart';
import 'logout_button.dart';
import 'profile_account_section.dart';
import 'profile_header_card.dart';
import 'profile_help_section.dart';
import 'profile_settings_section.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          kHorizontalPadding, 12, kHorizontalPadding, 24),
      children: [
        Center(
          child: Text(
            S.of(context).myAccount,
            style: TextStyles.textStyle19Bold,
          ),
        ),
        const SizedBox(height: 20),
        const ProfileHeaderCard(),
        const SizedBox(height: 24),
        const ProfileAccountSection(),
        const SizedBox(height: 20),
        const ProfileSettingsSection(),
        const SizedBox(height: 20),
        const ProfileHelpSection(),
        const SizedBox(height: 28),
        const LogoutButton(),
      ],
    );
  }
}
