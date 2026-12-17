import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';

/// Formats the values displayed to the user according to the language of the application.
extension ValueFormatter on BuildContext {
  /// "560.8 km" in English, "560,8 km" in French.
  String formatDistance(double distanceKm) {
    final distance = NumberFormat.decimalPatternDigits(
      locale: languageTag,
      decimalDigits: 1,
    ).format(distanceKm);

    return '$distance ${l10n.unitKilometers}';
  }

  /// "39.79 km/h" in English, "39,79 km/h" in French.
  String formatSpeed(double speedKmh) {
    final speed = NumberFormat.decimalPatternDigits(
      locale: languageTag,
      decimalDigits: 2,
    ).format(speedKmh);

    return '$speed ${l10n.unitKilometersPerHour}';
  }

  /// Time separating two teams, with its units: "0,3 s" in French, "0.3 s" in English, "1 min 05 s", "1 h 02 min 05 s".
  ///
  /// Under a minute, the tenths of a second tell apart the teams skating in the same pack, and the hundredths
  /// those crossing the line side by side. Only teams that crossed it at the same millisecond are tied.
  String formatGap(Duration gap) {
    final absoluteGap = gap.abs();
    if (absoluteGap == Duration.zero) {
      return l10n.gapTied;
    }

    if (absoluteGap < const Duration(milliseconds: 10)) {
      /* "0,00 s" would look like a tie */
      return '< ${_formatSeconds(0.01, decimalDigits: 2)}';
    }

    if (absoluteGap < const Duration(milliseconds: 100)) {
      final hundredthsOfSecond = absoluteGap.inMilliseconds ~/ 10;

      return _formatSeconds(hundredthsOfSecond / 100, decimalDigits: 2);
    }

    if (absoluteGap < const Duration(minutes: 1)) {
      final tenthsOfSecond = absoluteGap.inMilliseconds ~/ 100;

      return _formatSeconds(tenthsOfSecond / 10, decimalDigits: 1);
    }

    final hours = absoluteGap.inHours;
    final minutes = absoluteGap.inMinutes.remainder(60);
    final paddedSeconds = absoluteGap.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    if (hours == 0) {
      return '$minutes ${l10n.unitMinutes} $paddedSeconds ${l10n.unitSeconds}';
    }

    final paddedMinutes = minutes.toString().padLeft(2, '0');

    return '$hours ${l10n.unitHours} $paddedMinutes ${l10n.unitMinutes} $paddedSeconds ${l10n.unitSeconds}';
  }

  /// Duration spelled out with its units, to check what a compact time means: "40 min 38 s 270 ms" for "40:38.27".
  ///
  /// A signed duration keeps its sign, like a difference between two laps: "−3 s 400 ms".
  /// Without [withMilliseconds], the duration stops at the seconds, like the stopwatches.
  String formatDurationInFull(
    Duration duration, {
    bool isSigned = false,
    bool withMilliseconds = true,
  }) {
    final absoluteDuration = duration.abs();
    final hours = absoluteDuration.inHours;
    final minutes = absoluteDuration.inMinutes.remainder(60);
    final seconds = absoluteDuration.inSeconds.remainder(60);
    final milliseconds = absoluteDuration.inMilliseconds.remainder(1000);

    final units = [
      if (hours > 0) '$hours ${l10n.unitHours}',
      if (hours > 0 || minutes > 0) '$minutes ${l10n.unitMinutes}',
      '$seconds ${l10n.unitSeconds}',
      if (withMilliseconds && milliseconds > 0)
        '$milliseconds ${l10n.unitMilliseconds}',
    ];

    return '${_signOf(duration, isSigned: isSigned)}${units.join(' ')}';
  }

  /// "+" or "−" in front of a signed duration, nothing for zero or an unsigned duration.
  String _signOf(Duration duration, {required bool isSigned}) {
    if (!isSigned || duration == Duration.zero) {
      return '';
    }

    return duration.isNegative ? '−' : '+';
  }

  /// Seconds with their fraction and their unit: "0,04 s" in French, "0.04 s" in English.
  String _formatSeconds(double seconds, {required int decimalDigits}) {
    final formattedSeconds = NumberFormat.decimalPatternDigits(
      locale: languageTag,
      decimalDigits: decimalDigits,
    ).format(seconds);

    return '$formattedSeconds ${l10n.unitSeconds}';
  }

  /// Time of the day in the time zone of the device, with seconds: "22:06:32".
  String formatTimeOfDay(DateTime dateTime) {
    return DateFormat.Hms(languageTag).format(dateTime.toLocal());
  }
}
