import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';

// Locale Provider
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final hiveService = ref.watch(hiveServiceProvider);
  return LocaleNotifier(hiveService.settingsBox);
});

class LocaleNotifier extends StateNotifier<Locale> {
  final dynamic _box;
  static const String _kLocaleKey = 'locale';

  LocaleNotifier(this._box) : super(const Locale('en')) {
    _loadLocale();
  }

  void _loadLocale() {
    final String? languageCode = _box.get(_kLocaleKey);
    if (languageCode != null) {
      state = Locale(languageCode);
    }
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _box.put(_kLocaleKey, locale.languageCode);
  }
}

// Theme Provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  final hiveService = ref.watch(hiveServiceProvider);
  return ThemeNotifier(hiveService.settingsBox);
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  final dynamic _box;
  static const String _kThemeKey = 'theme_mode';

  ThemeNotifier(this._box) : super(ThemeMode.system) {
    _loadTheme();
  }

  void _loadTheme() {
    final String? themeString = _box.get(_kThemeKey);
    if (themeString != null) {
      state = ThemeMode.values.firstWhere(
        (e) => e.toString() == themeString,
        orElse: () => ThemeMode.system,
      );
    }
  }

  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    await _box.put(_kThemeKey, mode.toString());
  }
}
