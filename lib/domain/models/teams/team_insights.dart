import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';

part 'team_insights.freezed.dart';

/// Figures computed from the laps of a team, to help a coach follow its pace.
@freezed
abstract class LapStatistics with _$LapStatistics {
  const factory LapStatistics({
    /// Mean duration of the laps, breaks excluded. Null while no lap time is known.
    required Duration? averageLapTime,

    /// Duration the lap in progress should take, from the recent pace of the team.
    required Duration? expectedLapTime,

    /// Difference between the last lap and the one before: negative when the team got faster.
    required Duration? lastLapDelta,
  }) = _LapStatistics;
}

/// Distance between a team and one of its neighbors in the ranking.
@freezed
abstract class TeamGap with _$TeamGap {
  const factory TeamGap({
    required Team neighbor,

    /// Number of laps separating the two teams, zero when they are in the same lap.
    required int lapsDifference,

    /// Time separating the two teams when they are in the same lap, null otherwise.
    required Duration? timeDifference,
  }) = _TeamGap;
}

/// Neighbors of a team in the ranking of its race.
@freezed
abstract class TeamGaps with _$TeamGaps {
  const factory TeamGaps({
    /// Team ranked just before, null for the leader.
    required TeamGap? ahead,

    /// Team ranked just after, null for the last team.
    required TeamGap? behind,
  }) = _TeamGaps;
}
