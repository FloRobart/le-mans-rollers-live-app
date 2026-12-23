import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/models/live_edition/live_edition_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [LiveEditionApiClient].
final liveEditionApiClientProvider = Provider<LiveEditionApiClient>((ref) {
  return LiveEditionApiClient(apiClient: ref.read(apiClientProvider));
});

/// Live edition specific API wrapper using the shared [ApiClient] transport.
///
/// Every request is refused by the API with a 403 error when the user is not an administrator.
class LiveEditionApiClient {
  const LiveEditionApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/admin/live-edition';

  /// Gets the settings of the live edition.
  Future<LiveEditionDto> getLiveEdition() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);

    return LiveEditionDto.fromJson(response.data as Map<String, dynamic>);
  }

  /// Changes the settings of the live edition.
  Future<LiveEditionDto> updateLiveEdition(
    LiveEditionSettingsDto settings,
  ) async {
    final response = await apiClient.request(
      HttpMethod.put,
      _baseUrl,
      body: settings.toJson(),
    );

    return LiveEditionDto.fromJson(response.data as Map<String, dynamic>);
  }

  /// Finds the lists of a RaceResult event from its number.
  Future<RaceresultListsDto> getRaceresultLists(String eventNumber) async {
    final response = await apiClient.request(
      HttpMethod.get,
      '$_baseUrl/raceresult/${Uri.encodeComponent(eventNumber)}',
    );

    return RaceresultListsDto.fromJson(response.data as Map<String, dynamic>);
  }
}
