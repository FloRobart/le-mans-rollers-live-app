import 'package:dio/dio.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_detail_dto.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_roller_live_app/data/services/api/teams/team_api_client.dart';

const _notFoundStatusCode = 404;

/// Reads the teams from the remote API.
class TeamRepositoryRemote {
  const TeamRepositoryRemote({required this.teamApiClient});

  final TeamApiClient teamApiClient;

  /// Gets every team of the event by reading the ranking page after page.
  Future<List<TeamDto>> getTeams() async {
    final teams = <TeamDto>[];
    var page = 1;
    var hasNextPage = true;

    while (hasNextPage) {
      final teamsPage = await teamApiClient.getTeamsPage(page: page);

      teams.addAll(teamsPage.data);
      hasNextPage = teamsPage.pagination.hasNextPage;
      page++;
    }

    return teams;
  }

  /// Gets a team with all its laps, null when no team wears [dossard].
  Future<TeamDetailDto?> getTeamDetail(String dossard) async {
    try {
      return await teamApiClient.getTeam(dossard);
    } on DioException catch (error) {
      if (error.response?.statusCode == _notFoundStatusCode) {
        return null;
      }

      rethrow;
    }
  }
}
