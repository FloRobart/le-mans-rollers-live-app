import 'package:le_mans_roller_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';
import 'package:le_mans_roller_live_app/domain/models/laps/lap_mapper.dart';

extension TeamMapper on Team {
	TeamDto toDto() {
		return TeamDto(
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
			laps: laps.map((e) => e.toDto()).toList(),
		);
	}
}

