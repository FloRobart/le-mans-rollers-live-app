import 'package:dio/dio.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_detail_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/teams/team_api_client.dart';

const _notFoundStatusCode = 404;

/// Reads the teams from the remote API.
class TeamRepositoryRemote {
  const TeamRepositoryRemote({required this.teamApiClient});

  final TeamApiClient teamApiClient;

  /// Gets every team of an edition by reading the ranking page after page.
  Future<List<TeamDto>> getTeams({int? year}) async {
    final teams = <TeamDto>[];
    var page = 1;
    var hasNextPage = true;

    while (hasNextPage) {
      final teamsPage = await teamApiClient.getTeamsPage(
        page: page,
        year: year,
      );

      teams.addAll(teamsPage.data);
      hasNextPage = teamsPage.pagination.hasNextPage;
      page++;
    }

    return teams;
  }

  /// Gets a team of an edition with all its laps, null when no team wears [dossard].
  Future<TeamDetailDto?> getTeamDetail(String dossard, {int? year}) async {
    try {
      return await teamApiClient.getTeam(dossard, year: year);
    } on DioException catch (error) {
      if (error.response?.statusCode == _notFoundStatusCode) {
        return null;
      }

      rethrow;
    }
  }
}
