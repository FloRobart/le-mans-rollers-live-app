import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/live_timing/live_timing_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Stopwatch of the lap a team is currently skating, updated every second.
///
/// The time is computed from the last passage of the team: no data is exchanged with the server
/// between two passages. When no lap is in progress, [idleBuilder] decides what to display instead.
class CurrentLapStopwatch extends ConsumerWidget {
  const CurrentLapStopwatch({
    super.key,
    required this.team,
    required this.idleBuilder,
    this.style,
    this.styleBuilder,
  });

  final Team team;

  /// Builds what replaces the stopwatch when the team is not racing.
  final WidgetBuilder idleBuilder;

  /// Style of the stopwatch.
  final TextStyle? style;

  /// Adapts the style to the time already spent in the lap, for example to warn about a slow lap.
  final TextStyle? Function(Duration elapsed)? styleBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final race = ref.watch(raceProvider(team.race));
    final liveTiming = ref.watch(liveTimingUseCaseProvider);

    return LiveClockBuilder(
      builder: (context, now) {
        final elapsed = liveTiming.currentLapElapsed(team, race, now);
        if (elapsed == null) {
          return idleBuilder(context);
        }

        return DurationTooltip(
          duration: elapsed,
          withMilliseconds: false,
          child: Text(
            formatStopwatch(elapsed),
            style: styleBuilder?.call(elapsed) ?? style,
            maxLines: 1,
          ),
        );
      },
    );
  }
}
