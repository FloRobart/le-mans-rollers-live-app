import 'package:le_mans_rollers_live_app/data/repositories/race_events/race_event_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/race_events/race_event_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/race_events/race_event_api_client.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [RaceEventRepository].
final raceEventRepositoryProvider = Provider<RaceEventRepository>((ref) {
  final remote = RaceEventRepositoryRemote(
    raceEventApiClient: ref.read(raceEventApiClientProvider),
  );

  return RaceEventRepositoryImpl(remote: remote);
});

/// Repository interface for the event followed by the application.
abstract class RaceEventRepository {
  /// Gets an edition of the event, with the difference between the clock of the server and the clock of the device.
  ///
  /// Without [year], the live edition is returned.
  Future<RaceEvent> getRaceEvent({int? year});
}
