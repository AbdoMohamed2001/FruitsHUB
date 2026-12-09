import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/core/cubits/app_settings_cubit/app_settings_cubit.dart';
import 'package:fruits_app/core/utils/functions/getCachedUserData.dart';
import 'package:fruits_app/core/utils/text_styles.dart';
import 'package:fruits_app/features/home/presentation/cubits/profile_cubit/profile_cubit.dart';
import 'package:fruits_app/features/home/presentation/widgets/search_view/search_bar_disabled.dart';

import '../../../../core/utils/app_theme.dart';
import '../../../../core/utils/functions/time_greeting.dart';
import '../../../../core/utils/widgets/user_photo_avatar.dart';
import '../../../../generated/l10n.dart';
import '../views/main_view.dart';

/// Home header: profile + action buttons, a headline and the search bar.
class UserDataWidget extends StatelessWidget {
  const UserDataWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        //appBar
        BlocBuilder<ProfileCubit, ProfileState>(
          buildWhen: (previous, current) => current is ProfileSuccess,
          builder: (context, state) => const _HomeHeader(),
        ),
        const SizedBox(height: 18),
        //headline
        Text(
          S.of(context).homeHeadline,
          style: TextStyles.textStyle23Bold.copyWith(height: 1.25),
        ),
        const SizedBox(height: 14),
        const DisabledSearchBar(),
        const SizedBox(height: 14),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader();

  @override
  Widget build(BuildContext context) {
    // Rebuild when the theme setting changes.
    context.watch<AppSettingsCubit>();
    final isDark = context.isDark;
    final colors = context.colors;
    return Row(
      children: [
        //avatar with a thin ring in the brand accent; opens Profile
        GestureDetector(
          onTap: () => MainView.goToTab(context, MainView.profileTab),
          child: const UserPhotoAvatar(),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                timeGreeting(S.of(context)),
                style: TextStyles.textStyle13SemiBold
                    .copyWith(color: colors.onSurfaceVariant),
              ),
              Text(
                getCachedUserData().name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyles.textStyle16Bold,
              ),
            ],
          ),
        ),
        //dark / light mode (language lives in Profile > Settings)
        HeaderIconButton(
          tooltip: isDark ? S.of(context).lightMode : S.of(context).darkMode,
          icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          onTap: () => context
              .read<AppSettingsCubit>()
              .toggleTheme(isCurrentlyDark: isDark),
        ),
        const SizedBox(width: 8),
        //notification, with an unread dot
        HeaderIconButton(
          tooltip: S.of(context).notifications,
          icon: Icons.notifications_none_rounded,
          showDot: true,
        ),
      ],
    );
  }
}

/// Round icon button used in the home header.
class HeaderIconButton extends StatelessWidget {
  const HeaderIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    this.onTap,
    this.showDot = false,
    this.badge,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final bool showDot;

  /// Small text badge in the corner, e.g. the current language code.
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final circle = Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: colors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: colors.outlineVariant, width: 1.5),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(icon, size: 21, color: colors.onSurface),
          if (showDot)
            PositionedDirectional(
              top: 10,
              end: 11,
              child: Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: colors.secondary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
    final button = badge == null
        ? circle
        : Stack(
            clipBehavior: Clip.none,
            children: [
              circle,
              PositionedDirectional(
                bottom: -4,
                end: -4,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colors.surface, width: 1.5),
                  ),
                  child: Text(
                    badge!,
                    style: TextStyles.textStyle11SemiBold.copyWith(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          );
    return Tooltip(
      message: tooltip,
      child: onTap == null
          ? button
          : InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: button,
            ),
    );
  }
}
