import 'package:flutter/material.dart';

import '../../../../../../core/services/shared_prefs_services.dart';
import '../../../../../../core/utils/app_theme.dart';
import '../../../../../../generated/l10n.dart';
import 'profile_tile.dart';

/// Notifications on/off. The choice is saved; it will be connected to push
/// notifications later.
class NotificationsTile extends StatefulWidget {
  const NotificationsTile({super.key});

  @override
  State<NotificationsTile> createState() => _NotificationsTileState();
}

class _NotificationsTileState extends State<NotificationsTile> {
  static const _key = 'notifications_disabled';
  late bool _enabled = !Prefs.getBool(_key);

  void _toggle(bool value) {
    setState(() => _enabled = value);
    Prefs.setBool(_key, !value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ProfileTile(
      icon: Icons.notifications_none_rounded,
      title: S.of(context).notifications,
      onTap: () => _toggle(!_enabled),
      trailing: Switch.adaptive(
        value: _enabled,
        onChanged: _toggle,
        activeTrackColor: colors.primary,
        thumbColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? colors.onPrimary : null,
        ),
      ),
    );
  }
}
