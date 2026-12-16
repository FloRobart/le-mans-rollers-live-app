import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_detail_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/teams_page_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:le_mans_rollers_live_app/data/services/api/editions/edition_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [TeamApiClient].
final teamApiClientProvider = Provider<TeamApiClient>((ref) {
  return TeamApiClient(apiClient: ref.read(apiClientProvider));
});

/// Team specific API wrapper using the shared [ApiClient] transport.
class TeamApiClient {
  const TeamApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/teams';

  /// Gets one page of the ranking of an edition, without the laps of the teams.
  ///
  /// Without [year], the ranking of the live edition is returned.
  Future<TeamsPageDto> getTeamsPage({required int page, int? year}) async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: false,
      queryParameters: {'page': '$page', ...editionQueryParameters(year)},
    );

    return TeamsPageDto.fromJson(response.data as Map<String, dynamic>);
  }

  /// Gets a team of an edition with all its laps.
  ///
  /// Without [year], the team of the live edition is returned.
  Future<TeamDetailDto> getTeam(String dossard, {int? year}) async {
    final response = await apiClient.request(
      HttpMethod.get,
      '$_baseUrl/${Uri.encodeComponent(dossard)}',
      authenticated: false,
      queryParameters: editionQueryParameters(year),
    );

    return TeamDetailDto.fromJson(response.data as Map<String, dynamic>);
  }
}
