import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [LiveTimingUseCase].
final liveTimingUseCaseProvider = Provider<LiveTimingUseCase>((ref) {
  return const LiveTimingUseCase();
});

/// A lap in progress for longer than this is not a lap anymore: the team stopped,
/// or the end of its race is unknown. The timer is then hidden instead of counting for days.
const _longestMeaningfulLap = Duration(hours: 24);

/// Use case telling what a team is doing right now, from the last data of the timing system.
class LiveTimingUseCase {
  const LiveTimingUseCase();

  /// Tells the stage of [race] at [now]. A team whose race is unknown is considered as racing.
  RacePhase phaseOf(Race? race, DateTime now) {
    return race?.phaseAt(now) ?? RacePhase.running;
  }

  /// Finds when the lap in progress of a team started: at its last passage,
  /// or at the start of the race for a team still in its first lap.
  DateTime? lapStartOf(Team team, Race? race) {
    return team.lastPassageAt ?? race?.startAt;
  }

  /// Computes for how long the lap in progress of a team has been running at [now].
  ///
  /// Returns null when no lap is in progress: race not started, race finished, or timing unknown.
  Duration? currentLapElapsed(Team team, Race? race, DateTime now) {
    final lapStartedAt = lapStartOf(team, race);
    if (lapStartedAt == null || phaseOf(race, now) != RacePhase.running) {
      return null;
    }

    final elapsed = now.difference(lapStartedAt);

    return elapsed > _longestMeaningfulLap ? null : elapsed;
  }
}
