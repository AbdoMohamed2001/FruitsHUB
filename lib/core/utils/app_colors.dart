import 'package:flutter/material.dart';

/// Mawlana brand palette, taken from the logo: ink black, a violet accent and
/// soft neutral greys.
///
/// In widgets prefer the theme-aware colours (`context.colors.*`, see
/// `app_theme.dart`) so light and dark mode both work.
abstract class AppColors {
  // Brand
  static const Color ink = Color(0xff111111);
  static const Color violet = Color(0xff6B4BC4);
  static const Color violetLight = Color(0xffA48BFA);

  // Light mode
  static const Color lightBackground = Color(0xffEEF0EF);
  static const Color lightSurface = Colors.white;
  static const Color lightSurfaceMuted = Color(0xffF6F7F7);
  static const Color lightTextMuted = Color(0xff8A8F8E);

  // Dark mode
  static const Color darkBackground = Color(0xff0E0E11);
  static const Color darkSurface = Color(0xff1A1A1F);
  static const Color darkSurfaceMuted = Color(0xff25252C);
  static const Color darkBorder = Color(0xff2E2E36);
  static const Color darkText = Color(0xffF2F2F5);
  static const Color darkTextMuted = Color(0xff9A9AA6);

  // Status
  static const Color sale = Color(0xffE5484D);
  static const Color success = Color(0xff30A46C);

  /// Kept for older code; now the brand ink colour.
  static const Color kPrimary = ink;
}
