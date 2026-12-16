import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto.dart';
import 'package:le_mans_rollers_live_app/data/services/api/race_events/race_event_api_client.dart';

/// Reads the event from the remote API.
class RaceEventRepositoryRemote {
  const RaceEventRepositoryRemote({required this.raceEventApiClient});

  final RaceEventApiClient raceEventApiClient;

  Future<RaceEventDto> getRaceEvent({int? year}) {
    return raceEventApiClient.getRaceEvent(year: year);
  }
}
