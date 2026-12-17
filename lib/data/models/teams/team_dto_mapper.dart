import 'package:le_mans_rollers_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';

extension TeamDtoMapper on TeamDto {
  Team toDomain() {
    final lastPassage = lastPassageAt;
    final lastLapTime = lastLapTimeMs;
    final bestLapTime = bestLapTimeMs;

    return Team(
      dossard: dossard,
      pidTeam: pidTeam,
      race: race,
      generalRank: generalRank,
      teamName: teamName,
      nationalityCode: nationalityCode,
      category: category,
      categoryRank: categoryRank,
      lapsCount: lapsCount,
      distanceKm: distanceKm,
      averageSpeedKmh: averageSpeedKmh,
      totalTime: Duration(milliseconds: totalTimeMs),
      lastPassageAt: lastPassage == null ? null : DateTime.parse(lastPassage),
      lastLapTime: lastLapTime == null
          ? null
          : Duration(milliseconds: lastLapTime),
      bestLapTime: bestLapTime == null
          ? null
          : Duration(milliseconds: bestLapTime),
    );
  }
}
