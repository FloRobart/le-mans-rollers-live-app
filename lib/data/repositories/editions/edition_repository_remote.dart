import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/editions/edition_api_client.dart';

/// Reads the editions from the remote API.
class EditionRepositoryRemote {
  const EditionRepositoryRemote({required this.editionApiClient});

  final EditionApiClient editionApiClient;

  Future<EditionsDto> getEditions() {
    return editionApiClient.getEditions();
  }
}
