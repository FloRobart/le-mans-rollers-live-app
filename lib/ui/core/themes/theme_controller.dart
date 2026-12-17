import 'package:le_mans_rollers_live_app/config/shared_preferences_keys.dart';
import 'package:le_mans_rollers_live_app/data/services/storage/shared_preferences_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the theme chosen by the user: light, dark or the one of the system.
final themeControllerProvider = NotifierProvider<ThemeController, ThemeMode>(
  ThemeController.new,
);

/// Holds the theme chosen by the user and remembers it on the device.
class ThemeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final storedName = ref
        .read(sharedPreferencesProvider)
        .getString(SharedPreferencesKeys.themeMode);

    return ThemeMode.values.firstWhere(
      (themeMode) => themeMode.name == storedName,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> setMode(ThemeMode themeMode) async {
    state = themeMode;
    await ref
        .read(sharedPreferencesProvider)
        .setString(SharedPreferencesKeys.themeMode, themeMode.name);
  }
}
