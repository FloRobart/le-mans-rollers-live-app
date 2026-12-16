import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:le_mans_rollers_live_app/data/services/api/editions/edition_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [RaceEventApiClient].
final raceEventApiClientProvider = Provider<RaceEventApiClient>((ref) {
  return RaceEventApiClient(apiClient: ref.read(apiClientProvider));
});

/// Event specific API wrapper using the shared [ApiClient] transport.
class RaceEventApiClient {
  const RaceEventApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/event';

  /// Gets an edition of the event: its races, the time of the server and the freshness of the timing data.
  ///
  /// Without [year], the live edition is returned.
  Future<RaceEventDto> getRaceEvent({int? year}) async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: false,
      queryParameters: editionQueryParameters(year),
    );

    return RaceEventDto.fromJson(response.data as Map<String, dynamic>);
  }
}
