import 'package:le_mans_rollers_live_app/config/shared_preferences_keys.dart';
import 'package:le_mans_rollers_live_app/data/services/storage/shared_preferences_provider.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the language chosen by the user, null to follow the language of the system.
final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);

/// Names of the supported languages, each written in its own language so that anyone can find theirs.
///
/// A language added to the l10n folder without a name here is listed with its language code.
const Map<String, String> languageNames = {
  'fr': 'Français',
  'en': 'English',
  'de': 'Deutsch',
  'es': 'Español',
  'it': 'Italiano',
};

/// Holds the language chosen by the user and remembers it on the device.
class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() {
    final storedLanguageCode = ref
        .read(sharedPreferencesProvider)
        .getString(SharedPreferencesKeys.locale);
    final isSupported = AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == storedLanguageCode,
    );

    return isSupported ? Locale(storedLanguageCode!) : null;
  }

  /// Sets the language of the application, null to follow the language of the system.
  Future<void> setLocale(Locale? locale) async {
    state = locale;

    final preferences = ref.read(sharedPreferencesProvider);
    if (locale == null) {
      await preferences.remove(SharedPreferencesKeys.locale);
      return;
    }

    await preferences.setString(
      SharedPreferencesKeys.locale,
      locale.languageCode,
    );
  }
}

/// Shortcuts to read the translations from a widget.
extension LocalizationContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Language tag used to format the dates and the numbers, for example "fr".
  String get languageTag => Localizations.localeOf(this).toLanguageTag();
}
