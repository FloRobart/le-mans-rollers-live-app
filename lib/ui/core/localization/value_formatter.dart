import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:le_mans_roller_live_app/ui/core/localization/locale_controller.dart';

/// Formats the values displayed to the user according to the language of the application.
extension ValueFormatter on BuildContext {
  /// "560.8 km" in English, "560,8 km" in French.
  String formatDistance(double distanceKm) {
    final distance = NumberFormat.decimalPatternDigits(locale: languageTag, decimalDigits: 1).format(distanceKm);

    return '$distance ${l10n.unitKilometers}';
  }

  /// "39.79 km/h" in English, "39,79 km/h" in French.
  String formatSpeed(double speedKmh) {
    final speed = NumberFormat.decimalPatternDigits(locale: languageTag, decimalDigits: 2).format(speedKmh);

    return '$speed ${l10n.unitKilometersPerHour}';
  }

  /// Time of the day in the time zone of the device, with seconds: "22:06:32".
  String formatTimeOfDay(DateTime dateTime) {
    return DateFormat.Hms(languageTag).format(dateTime.toLocal());
  }
}
