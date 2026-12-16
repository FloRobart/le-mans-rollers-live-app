import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';

/// Start of the race used by the test data.
final raceStart = DateTime.utc(2027, 7, 3, 14);

/// Builds a team with sensible defaults, each test only giving what matters to it.
Team buildTeam({
  String dossard = '1',
  String race = '24H',
  int? generalRank = 1,
  String teamName = 'TEAM',
  String? nationalityCode = 'FR',
  String category = '24h SOLO Homme',
  int lapsCount = 10,
  DateTime? lastPassageAt,
  Duration? lastLapTime,
  Duration? bestLapTime,
}) {
  return Team(
    dossard: dossard,
    pidTeam: dossard,
    race: race,
    generalRank: generalRank,
    teamName: teamName,
    nationalityCode: nationalityCode,
    category: category,
    categoryRank: generalRank,
    lapsCount: lapsCount,
    distanceKm: lapsCount * 4.185,
    averageSpeedKmh: 30,
    totalTime: const Duration(hours: 1),
    lastPassageAt: lastPassageAt,
    lastLapTime: lastLapTime,
    bestLapTime: bestLapTime,
  );
}

/// Builds consecutive laps from their durations in seconds, the first one starting with the race.
/// A null duration is a lap whose time is unknown: it lasts 6 minutes on the clock.
List<Lap> buildLaps(List<int?> lapSeconds) {
  final laps = <Lap>[];
  var passageAt = raceStart;

  for (final seconds in lapSeconds) {
    passageAt = passageAt.add(Duration(seconds: seconds ?? 360));
    laps.add(
      Lap(
        lapNumber: laps.length + 1,
        passageAt: passageAt,
        lapTime: seconds == null ? null : Duration(seconds: seconds),
      ),
    );
  }

  return laps;
}
