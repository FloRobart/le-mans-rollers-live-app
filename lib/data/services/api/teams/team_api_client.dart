import 'package:le_mans_roller_live_app/config/app_config.dart';
import 'package:le_mans_roller_live_app/data/models/teams/team_detail_dto.dart';
import 'package:le_mans_roller_live_app/data/models/teams/teams_page_dto.dart';
import 'package:le_mans_roller_live_app/data/services/api/api_client.dart';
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

  /// Gets one page of the ranking, without the laps of the teams.
  Future<TeamsPageDto> getTeamsPage({required int page}) async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: false,
      queryParameters: {'page': '$page'},
    );

    return TeamsPageDto.fromJson(response.data as Map<String, dynamic>);
  }

  /// Gets a team with all its laps.
  Future<TeamDetailDto> getTeam(String dossard) async {
    final response = await apiClient.request(
      HttpMethod.get,
      '$_baseUrl/${Uri.encodeComponent(dossard)}',
      authenticated: false,
    );

    return TeamDetailDto.fromJson(response.data as Map<String, dynamic>);
  }
}
