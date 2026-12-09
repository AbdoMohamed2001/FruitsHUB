import 'package:flutter/material.dart';
import 'package:fruits_app/features/splash/presentation/views/widgets/splash_view_body.dart';

import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_theme.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Same colours as the native launch screen (see pubspec.yaml,
      // flutter_native_splash), so the hand-off is seamless.
      backgroundColor: context.isDark ? AppColors.darkBackground : Colors.white,
      body: const SplashViewBody(),
    );
  }
}
