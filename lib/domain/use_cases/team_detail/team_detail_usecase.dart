import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_insights.dart';
import 'package:le_mans_rollers_live_app/utils/duration_statistics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [TeamDetailUseCase].
final teamDetailUseCaseProvider = Provider<TeamDetailUseCase>((ref) {
  return TeamDetailUseCase(teamRepository: ref.read(teamRepositoryProvider));
});

/// Number of recent laps describing the current pace of a team.
const _recentLapsCount = 5;

/// A lap this many times longer than the usual one includes a break (relay issue, rest of a solo skater).
const _breakLapFactor = 2;

/// Use case for the detail of a team: loading its laps and reading its pace from them.
class TeamDetailUseCase {
  const TeamDetailUseCase({required this.teamRepository});

  final TeamRepository teamRepository;

  /*=====*/
  /* GET */
  /*=====*/
  /// Gets a team of an edition with all its laps, null when no team wears [dossard].
  /// Without [year], the live edition is read.
  Future<TeamDetail?> getTeamDetail(String dossard, {int? year}) {
    return teamRepository.getTeamDetail(dossard, year: year);
  }

  /*=========*/
  /* COMPUTE */
  /*=========*/
  /// Computes the pace of a team from its laps, sorted from the first to the last one.
  LapStatistics computeLapStatistics(List<Lap> laps) {
    final lapTimes = laps
        .map((lap) => lap.lapTime)
        .whereType<Duration>()
        .toList();
    final recentLapTimes = lapTimes.length <= _recentLapsCount
        ? lapTimes
        : lapTimes.sublist(lapTimes.length - _recentLapsCount);

    return LapStatistics(
      averageLapTime: meanDuration(_withoutBreaks(lapTimes)),

      /* The median ignores a break among the recent laps, where a mean would be distorted by it */
      expectedLapTime: medianDuration(recentLapTimes),
      lastLapDelta: _computeLastLapDelta(laps),
    );
  }

  /// Estimates when a team will next cross the line, null when its pace is unknown.
  ///
  /// [lapStartedAt] is the moment the lap in progress started.
  DateTime? estimateNextPassage(
    DateTime? lapStartedAt,
    LapStatistics statistics,
  ) {
    final expectedLapTime = statistics.expectedLapTime;
    if (lapStartedAt == null || expectedLapTime == null) {
      return null;
    }

    return lapStartedAt.add(expectedLapTime);
  }

  /// Finds the neighbors of a team among [teams], the teams of the whole event.
  TeamGaps computeGaps(Team team, List<Team> teams) {
    final rankedTeams =
        teams
            .where(
              (candidate) =>
                  candidate.race == team.race && candidate.generalRank != null,
            )
            .toList()
          ..sort(
            (first, second) =>
                first.generalRank!.compareTo(second.generalRank!),
          );

    final teamIndex = rankedTeams.indexWhere(
      (candidate) => candidate.dossard == team.dossard,
    );
    if (teamIndex == -1) {
      return const TeamGaps(ahead: null, behind: null);
    }

    final hasTeamBehind = teamIndex < rankedTeams.length - 1;

    return TeamGaps(
      ahead: teamIndex > 0
          ? _computeGap(team, rankedTeams[teamIndex - 1])
          : null,
      behind: hasTeamBehind
          ? _computeGap(team, rankedTeams[teamIndex + 1])
          : null,
    );
  }

  /*=========*/
  /* HELPERS */
  /*=========*/
  List<Duration> _withoutBreaks(List<Duration> lapTimes) {
    final usualLapTime = medianDuration(lapTimes);
    if (usualLapTime == null) {
      return lapTimes;
    }

    return lapTimes
        .where((lapTime) => lapTime <= usualLapTime * _breakLapFactor)
        .toList();
  }

  Duration? _computeLastLapDelta(List<Lap> laps) {
    if (laps.length < 2) {
      return null;
    }

    final lastLapTime = laps[laps.length - 1].lapTime;
    final previousLapTime = laps[laps.length - 2].lapTime;
    if (lastLapTime == null || previousLapTime == null) {
      return null;
    }

    return lastLapTime - previousLapTime;
  }

  TeamGap _computeGap(Team team, Team neighbor) {
    final lapsDifference = (team.lapsCount - neighbor.lapsCount).abs();
    final teamPassage = team.lastPassageAt;
    final neighborPassage = neighbor.lastPassageAt;
    final canCompareTimes =
        lapsDifference == 0 && teamPassage != null && neighborPassage != null;

    return TeamGap(
      neighbor: neighbor,
      lapsDifference: lapsDifference,
      timeDifference: canCompareTimes
          ? teamPassage.difference(neighborPassage).abs()
          : null,
    );
  }
}
