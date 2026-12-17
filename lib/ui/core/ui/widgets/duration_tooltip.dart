import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';

/// Spells out a compact time with all its units when the pointer hovers it, or on a long press:
/// "40:38.27" reads "40 min 38 s 270 ms". Nothing is added when the time is unknown.
class DurationTooltip extends StatelessWidget {
  const DurationTooltip({
    super.key,
    required this.duration,
    required this.child,
    this.meaning,
    this.isSigned = false,
    this.withMilliseconds = true,
  });

  final Duration? duration;
  final Widget child;

  /// What the time measures, written above its units.
  final String? meaning;

  /// Keeps the sign of a difference between two times.
  final bool isSigned;

  /// False for the times displayed to the second, like the stopwatches.
  final bool withMilliseconds;

  @override
  Widget build(BuildContext context) {
    final duration = this.duration;
    if (duration == null) {
      return child;
    }

    final durationInFull = context.formatDurationInFull(
      duration,
      isSigned: isSigned,
      withMilliseconds: withMilliseconds,
    );
    final meaning = this.meaning;

    return Tooltip(
      message: meaning == null ? durationInFull : '$meaning\n$durationInFull',
      child: child,
    );
  }
}
