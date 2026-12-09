import 'package:flutter/material.dart';

import '../../../generated/assets.dart';
import '../app_theme.dart';

/// The Mawlana wordmark. In dark mode it is drawn in white so it stays
/// readable on the dark background.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height});

  final double? height;

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      Assets.imagesMawlanaLogo,
      height: height,
      fit: BoxFit.contain,
    );
    if (!context.isDark) return logo;
    return ColorFiltered(
      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
      child: logo,
    );
  }
}
