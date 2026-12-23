import 'package:le_mans_rollers_live_app/data/models/live_edition/live_edition_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/live_edition/live_edition_api_client.dart';

/// Reads and changes the live edition through the remote API.
class LiveEditionRepositoryRemote {
  const LiveEditionRepositoryRemote({required this.liveEditionApiClient});

  final LiveEditionApiClient liveEditionApiClient;

  Future<LiveEditionDto> getLiveEdition() {
    return liveEditionApiClient.getLiveEdition();
  }

  Future<LiveEditionDto> updateLiveEdition(LiveEditionSettingsDto settings) {
    return liveEditionApiClient.updateLiveEdition(settings);
  }

  Future<RaceresultListsDto> getRaceresultLists(String eventNumber) {
    return liveEditionApiClient.getRaceresultLists(eventNumber);
  }
}
