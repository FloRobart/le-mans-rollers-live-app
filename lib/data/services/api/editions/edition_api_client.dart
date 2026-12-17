import 'package:le_mans_rollers_live_app/config/app_config.dart';
import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [EditionApiClient].
final editionApiClientProvider = Provider<EditionApiClient>((ref) {
  return EditionApiClient(apiClient: ref.read(apiClientProvider));
});

/// Query parameters selecting the edition of the requested results.
///
/// The live edition needs none: the API returns it by default, whatever its year.
Map<String, String> editionQueryParameters(int? year) {
  if (year == null) {
    return const {};
  }

  return {'year': '$year'};
}

/// Edition specific API wrapper using the shared [ApiClient] transport.
class EditionApiClient {
  const EditionApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/editions';

  /// Gets the editions whose results can be displayed, the most recent first.
  Future<EditionsDto> getEditions() async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: false,
    );

    return EditionsDto.fromJson(response.data as Map<String, dynamic>);
  }
}
