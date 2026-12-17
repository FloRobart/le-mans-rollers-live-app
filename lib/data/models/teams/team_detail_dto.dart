import 'package:le_mans_rollers_live_app/data/models/laps/lap_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/laps/lap_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';

/// A team with its laps as sent by the API: the laps are a property of the team object.
class TeamDetailDto {
  const TeamDetailDto({required this.team, required this.laps});

  factory TeamDetailDto.fromJson(Map<String, dynamic> json) {
    final laps = json['laps'] as List<dynamic>;

    return TeamDetailDto(
      team: TeamDto.fromJson(json),
      laps: laps
          .map((lap) => LapDto.fromJson(lap as Map<String, dynamic>))
          .toList(),
    );
  }

  final TeamDto team;
  final List<LapDto> laps;

  TeamDetail toDomain() {
    return TeamDetail(
      team: team.toDomain(),
      laps: laps.map((lap) => lap.toDomain()).toList(),
    );
  }
}
