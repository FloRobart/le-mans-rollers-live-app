import 'package:freezed_annotation/freezed_annotation.dart';

part 'team.freezed.dart';

/// A team (or solo skater) with its position in the ranking of its race.
@freezed
abstract class Team with _$Team {
  const factory Team({
    required String dossard,
    required String pidTeam,

    /// Race the team takes part in. Each race has its own ranking.
    required String race,

    /// Rank in the race, null while the team is not ranked.
    required int? generalRank,
    required String teamName,

    /// ISO 3166-1 alpha-2 country code, null when unknown.
    required String? nationalityCode,
    required String category,

    /// Rank in the category, null while the team is not ranked.
    required int? categoryRank,
    required int lapsCount,
    required double distanceKm,
    required double averageSpeedKmh,

    /// Race time at the last passage of the team.
    required Duration totalTime,

    /// Moment the team last crossed the line: the lap in progress started then.
    required DateTime? lastPassageAt,
    required Duration? lastLapTime,
    required Duration? bestLapTime,
  }) = _Team;
}
