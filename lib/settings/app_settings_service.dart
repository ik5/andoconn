import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'language_options.dart';

/// Dart wrapper for small app preferences stored by the Android activity.
class AppSettingsService {
  const AppSettingsService();

  static const MethodChannel _channel = MethodChannel(
    'com.linesip.andoconn/connectivity',
  );

  /// Reads the saved theme mode; defaults to [ThemeMode.system].
  Future<ThemeMode> loadThemeMode() async {
    final String? token = await _channel.invokeMethod<String>('getThemeMode');
    return switch (token) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  /// Saves the chosen theme mode so the next launch uses it.
  Future<void> saveThemeMode(ThemeMode mode) async {
    final String token = switch (mode) {
      ThemeMode.system => 'system',
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
    };
    await _channel.invokeMethod<void>('setThemeMode', <String, String>{
      'mode': token,
    });
  }

  /// Reads the Android app version name, for display in the navigation drawer.
  Future<String?> loadAppVersion() async {
    return _channel.invokeMethod<String>('getAppVersion');
  }

  /// Reads the saved interface language code; defaults to [defaultLanguageCode].
  Future<String> loadLanguageCode() async {
    final String? code = await _channel.invokeMethod<String>('getLanguageCode');
    return languageOptionForCode(code).code;
  }

  /// Saves the chosen language code so the next launch uses it.
  Future<void> saveLanguageCode(String code) async {
    await _channel.invokeMethod<void>('setLanguageCode', <String, String>{
      'code': code,
    });
  }
}
