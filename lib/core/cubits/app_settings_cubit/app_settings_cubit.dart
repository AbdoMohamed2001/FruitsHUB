import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/shared_prefs_services.dart';

part 'app_settings_state.dart';

/// App-wide language and theme, saved in SharedPreferences.
class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit() : super(_loadSaved());

  static const _localeKey = 'app_locale';
  static const _themeKey = 'app_theme_mode';

  /// Supported app languages: Arabic, English, Malay.
  static const supportedLanguageCodes = ['ar', 'en', 'ms'];

  static AppSettingsState _loadSaved() {
    final code = Prefs.getString(_localeKey);
    return AppSettingsState(
      locale: Locale(supportedLanguageCodes.contains(code) ? code! : 'ar'),
      themeMode: switch (Prefs.getString(_themeKey)) {
        'dark' => ThemeMode.dark,
        'system' => ThemeMode.system,
        _ => ThemeMode.light,
      },
    );
  }

  void changeLanguage(String languageCode) {
    if (!supportedLanguageCodes.contains(languageCode)) return;
    Prefs.setString(_localeKey, languageCode);
    emit(state.copyWith(locale: Locale(languageCode)));
  }

  /// Light, dark, or follow the phone's setting.
  void setThemeMode(ThemeMode mode) {
    Prefs.setString(_themeKey, mode.name);
    emit(state.copyWith(themeMode: mode));
  }

  /// Switches between light and dark. [isCurrentlyDark] is what's on screen
  /// now (it matters when the mode is "system").
  void toggleTheme({required bool isCurrentlyDark}) {
    setThemeMode(isCurrentlyDark ? ThemeMode.light : ThemeMode.dark);
  }
}
