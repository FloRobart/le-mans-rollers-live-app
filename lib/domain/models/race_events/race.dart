import 'package:freezed_annotation/freezed_annotation.dart';

part 'race.freezed.dart';

/// Stage of a race at a given moment.
enum RacePhase { notStarted, running, finished }

/// A race of the event. Several races run at the same time, each one with its own ranking.
@freezed
abstract class Race with _$Race {
  const Race._();

  const factory Race({
    required String id,

    /// Start of the race, null while the timing system cannot tell it.
    required DateTime? startAt,

    /// Duration of the race, null when it is unknown.
    required Duration? duration,
    required int teamsCount,
  }) = _Race;

  /// End of the race, null when its start or its duration is unknown.
  DateTime? get endAt {
    final start = startAt;
    final raceDuration = duration;
    if (start == null || raceDuration == null) {
      return null;
    }

    return start.add(raceDuration);
  }

  /// Tells the stage of the race at [now].
  ///
  /// A race whose start is unknown is considered as running: hiding live
  /// information by mistake would be worse than showing it for nothing.
  RacePhase phaseAt(DateTime now) {
    final start = startAt;
    if (start != null && now.isBefore(start)) {
      return RacePhase.notStarted;
    }

    final end = endAt;
    if (end != null && !now.isBefore(end)) {
      return RacePhase.finished;
    }

    return RacePhase.running;
  }
}
