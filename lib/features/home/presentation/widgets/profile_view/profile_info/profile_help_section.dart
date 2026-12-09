import 'package:flutter/material.dart';

import '../../../../../../generated/l10n.dart';
import 'profile_section.dart';
import 'profile_tile.dart';

/// Help & about.
class ProfileHelpSection extends StatelessWidget {
  const ProfileHelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSection(
      title: S.of(context).help,
      children: [
        ProfileTile(
          icon: Icons.info_outline_rounded,
          title: S.of(context).aboutUs,
          onTap: () => Navigator.pushNamed(context, '/about_us'),
        ),
      ],
    );
  }
}
