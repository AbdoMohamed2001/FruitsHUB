import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/utils/app_theme.dart';

/// Unselected tab: a muted icon.
class NavBarInActive extends StatelessWidget {
  const NavBarInActive({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Center(
        child: SvgPicture.asset(
          image,
          width: 22,
          height: 22,
          colorFilter: ColorFilter.mode(
            context.colors.onSurfaceVariant,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
