import 'package:le_mans_rollers_live_app/config/assets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Configuration values set at compile time with `--dart-define`, with their fallbacks.
///
/// The fallbacks are the production addresses: the CI and F-Droid build the mobile
/// application without any `--dart-define`. Development uses the addresses of `.env`.
abstract class CompiledAppConfig {
  static const String fallbackAppName = 'Le Mans Rollers Live';
  static const String fallbackAuthUrl = 'https://api.floraccess.florobart.fr';
  static const String fallbackDataUrl =
      'https://api.le-mans-rollers-live.florobart.fr';

  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: fallbackAppName,
  );
  static const String authUrl = String.fromEnvironment(
    'AUTH_URL',
    defaultValue: fallbackAuthUrl,
  );
  static const String dataUrl = String.fromEnvironment(
    'DATA_URL',
    defaultValue: fallbackDataUrl,
  );
}

/// Global configuration of the application.
class AppConfig {
  static late final String appName;

  /// URL of the API providing the timing data and storing the favorites.
  static late final String dataUrl;

  /// URL of the authentication API (FlorAccess).
  static late final String authUrl;

  static String appVersion = '';

  /// Loads the configuration values with this priority:
  /// 1) optional `.env` file served at runtime and loaded by flutter_dotenv
  /// 2) values given at compile time with `--dart-define`
  /// 3) hard-coded fallback values
  static Future<void> load() async {
    final overrides = await _loadRuntimeOverrides();

    appName = _resolveConfigValue(
      key: 'APP_NAME',
      compileTimeValue: CompiledAppConfig.appName,
      overrides: overrides,
    );
    authUrl = _resolveConfigValue(
      key: 'AUTH_URL',
      compileTimeValue: CompiledAppConfig.authUrl,
      overrides: overrides,
    );
    dataUrl = _resolveConfigValue(
      key: 'DATA_URL',
      compileTimeValue: CompiledAppConfig.dataUrl,
      overrides: overrides,
    );

    try {
      final packageInfo = await PackageInfo.fromPlatform();
      appVersion = '${packageInfo.version}+${packageInfo.buildNumber}';
    } catch (error) {
      debugPrint('Unable to read the version of the application: $error');
    }
  }

  /// Loads the values that can replace the compiled ones without rebuilding the application.
  static Future<Map<String, String>> _loadRuntimeOverrides() async {
    final overrides = <String, String>{};

    try {
      await dotenv.load(fileName: Assets.webDotEnvPath, isOptional: true);
      overrides.addAll(dotenv.env);
    } catch (error) {
      debugPrint('Unable to load the .env file: $error');
    }

    return overrides;
  }

  static String _resolveConfigValue({
    required String key,
    required String compileTimeValue,
    required Map<String, String> overrides,
  }) {
    final runtimeValue = overrides[key]?.trim();
    if (runtimeValue != null && runtimeValue.isNotEmpty) {
      return runtimeValue;
    }

    return compileTimeValue;
  }
}
