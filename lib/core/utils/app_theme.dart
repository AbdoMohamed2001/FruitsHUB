import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'text_styles.dart';

/// Light and dark themes for Mawlana. Both are built by the same function so
/// switching between them is safe.
///
/// Colour roles used across the app:
/// - `primary`            ink (black in light, near-white in dark): main
///                        buttons, selected chips, active nav icon, prices
/// - `onPrimary`          text/icons on primary
/// - `secondary`          violet brand accent
/// - `surface`            cards and containers
/// - `surfaceContainerHighest` muted fills (unselected chips, inputs)
/// - `onSurface`          main text
/// - `onSurfaceVariant`   muted text
/// - `outlineVariant`     card borders
abstract class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  /// Status bar + Android navigation bar style for [theme]: transparent
  /// status bar (the screen colour shows through) with icons that contrast
  /// with the background. Applied app-wide in `MaterialApp.builder`, so
  /// screens without an AppBar no longer get Android's grey status bar.
  static SystemUiOverlayStyle overlayStyleFor(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;
    return SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      systemNavigationBarColor: theme.scaffoldBackgroundColor,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark,
      systemStatusBarContrastEnforced: false,
    );
  }

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: isDark ? AppColors.darkText : AppColors.ink,
      onPrimary: isDark ? AppColors.ink : Colors.white,
      secondary: isDark ? AppColors.violetLight : AppColors.violet,
      onSecondary: Colors.white,
      error: AppColors.sale,
      onError: Colors.white,
      surface: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      onSurface: isDark ? AppColors.darkText : AppColors.ink,
      onSurfaceVariant:
          isDark ? AppColors.darkTextMuted : AppColors.lightTextMuted,
      surfaceContainerHighest:
          isDark ? AppColors.darkSurfaceMuted : AppColors.lightSurfaceMuted,
      surfaceContainerHigh:
          isDark ? AppColors.darkSurfaceMuted : AppColors.lightSurfaceMuted,
      outline: isDark ? AppColors.darkBorder : const Color(0xffDADDDC),
      outlineVariant: isDark ? AppColors.darkBorder : Colors.white,
    );
    final background =
        isDark ? AppColors.darkBackground : AppColors.lightBackground;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: GoogleFonts.cairo().fontFamily,
      // Material widgets (dialogs, list tiles, buttons, app bars...) use the
      // same type scale as TextStyles.
      textTheme: TextTheme(
        headlineSmall: TextStyles.headlineLarge,
        titleLarge: TextStyles.headline,
        titleMedium: TextStyles.title,
        titleSmall: TextStyles.bodyStrong,
        bodyLarge: TextStyles.bodyLarge,
        bodyMedium: TextStyles.body,
        bodySmall: TextStyles.caption,
        labelLarge: TextStyles.label,
        labelMedium: TextStyles.bodyStrong,
        labelSmall: TextStyles.captionStrong,
      ),
      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: colorScheme.outline,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          // statusBarBrightness is for iOS, statusBarIconBrightness for Android.
          statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: const StadiumBorder(),
        ),
      ),
      inputDecorationTheme: _inputTheme(colorScheme, isDark),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.primary,
        contentTextStyle: TextStyle(color: colorScheme.onPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme:
          ProgressIndicatorThemeData(color: colorScheme.primary),
    );
  }

  /// Default look of every text field in the app.
  static InputDecorationTheme _inputTheme(ColorScheme colors, bool isDark) {
    OutlineInputBorder border(Color color, [double width = 1.5]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: color, width: width),
        );
    final idle = isDark ? AppColors.darkBorder : const Color(0xffE3E6E5);
    return InputDecorationTheme(
      filled: true,
      fillColor: colors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      hintStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colors.onSurfaceVariant,
      ),
      labelStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: colors.onSurfaceVariant,
      ),
      floatingLabelStyle: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: colors.onSurface,
      ),
      errorStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      prefixIconColor: colors.onSurfaceVariant,
      suffixIconColor: colors.onSurfaceVariant,
      border: border(idle),
      enabledBorder: border(idle),
      disabledBorder: border(idle.withValues(alpha: 0.5)),
      focusedBorder: border(colors.primary),
      errorBorder: border(AppColors.sale),
      focusedErrorBorder: border(AppColors.sale),
    );
  }
}

/// Shortcuts for theme-aware colours: `context.colors.primary`,
/// `context.isDark`.
extension AppThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
