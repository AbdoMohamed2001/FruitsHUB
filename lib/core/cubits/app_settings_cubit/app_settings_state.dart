part of 'app_settings_cubit.dart';

class AppSettingsState {
  final Locale locale;
  final ThemeMode themeMode;

  const AppSettingsState({required this.locale, required this.themeMode});

  bool get isDark => themeMode == ThemeMode.dark;

  AppSettingsState copyWith({Locale? locale, ThemeMode? themeMode}) {
    return AppSettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }
}
