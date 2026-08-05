import 'package:le_mans_roller_live_app/data/models/laps/lap_dto_mapper.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';

extension TeamDtoMapper on TeamDto {
  Team toDomain() {
    return Team(
      dossard: dossard,
      pidTeam: pidTeam,
      generalRank: generalRank,
      teamName: teamName,
      nationalityImage: nationalityImage,
      lapsCount: lapsCount,
      distance: distance,
      averageSpeed: averageSpeed,
      totalTime: totalTime,
      category: category,
      laps: laps.map((e) => e.toDomain()).toList(),
    );
  }
}
