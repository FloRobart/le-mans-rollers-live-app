const _minusSign = '−';

String _twoDigits(int value) => value.toString().padLeft(2, '0');

/// Formats a running time without fractions of a second: "4:12", "1:02:45".
///
/// A negative duration is displayed as zero: a clock slightly ahead must not show a negative timer.
String formatStopwatch(Duration duration) {
  final elapsed = duration.isNegative ? Duration.zero : duration;
  final hours = elapsed.inHours;
  final minutes = elapsed.inMinutes.remainder(60);
  final seconds = elapsed.inSeconds.remainder(60);

  if (hours > 0) {
    return '$hours:${_twoDigits(minutes)}:${_twoDigits(seconds)}';
  }

  return '$minutes:${_twoDigits(seconds)}';
}

/// Formats a lap time with hundredths of a second: "6:25.80", "2:16:39.54".
String formatLapTime(Duration lapTime) {
  final hundredths = lapTime.inMilliseconds.remainder(1000) ~/ 10;

  return '${formatStopwatch(lapTime)}.${_twoDigits(hundredths)}';
}

/// Formats the difference between two lap times, always signed: "+12.3 s", "−3.4 s", "+1:05".
String formatDelta(Duration delta) {
  final sign = delta.isNegative ? _minusSign : '+';
  final absoluteDelta = delta.abs();

  if (absoluteDelta < const Duration(minutes: 1)) {
    final tenths = absoluteDelta.inMilliseconds.remainder(1000) ~/ 100;
    return '$sign${absoluteDelta.inSeconds}.$tenths s';
  }

  return '$sign${formatStopwatch(absoluteDelta)}';
}
