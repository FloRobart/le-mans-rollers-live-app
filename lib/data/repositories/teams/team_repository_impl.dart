import 'package:le_mans_roller_live_app/data/models/teams/team_dto_mapper.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_roller_live_app/data/repositories/teams/team_repository_remote.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team.dart';
import 'package:le_mans_roller_live_app/domain/models/teams/team_detail.dart';

class TeamRepositoryImpl implements TeamRepository {
  const TeamRepositoryImpl({required this.remote});

  final TeamRepositoryRemote remote;

  @override
  Future<List<Team>> getTeams() async {
    final teams = await remote.getTeams();

    return teams.map((team) => team.toDomain()).toList();
  }

  @override
  Future<TeamDetail?> getTeamDetail(String dossard) async {
    final teamDetail = await remote.getTeamDetail(dossard);

    return teamDetail?.toDomain();
  }
}
