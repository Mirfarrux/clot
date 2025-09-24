import 'dart:developer';

import 'package:clot/core/app/extensions/string_ext.dart';
import 'package:clot/core/app/extensions/theme_ext.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  final SharedPreferences _preferences;

  const CacheHelper(this._preferences);

  static const _themeModeKey = 'theme-mode';

  // Theme Mode
  Future<void> cacheThemeMode(ThemeMode themeMode) async {
    await _preferences.setString(_themeModeKey, themeMode.stringValue);
    log('Cached theme mode: $themeMode');
  }

  ThemeMode getThemeMode() {
    final themeModeString = _preferences.getString(_themeModeKey);
    log('Retrieved theme mode from cache: $themeModeString');
    log("theme from cache: ${themeModeString?.toThemeMode}");
    final themeMode = themeModeString?.toThemeMode ?? ThemeMode.dark;
    return themeMode;
  }
}
