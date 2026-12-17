import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/race_events/race_event_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_resource_notifier.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the displayed edition of the event, kept up to date.
final raceEventControllerProvider =
    NotifierProvider<RaceEventController, LiveResource<RaceEvent>>(
      RaceEventController.new,
    );

/// Provides a race of the event from its identifier, null while the event is unknown or has no such race.
final raceProvider = Provider.family<Race?, String>((ref, raceId) {
  return ref.watch(
    raceEventControllerProvider.select(
      (raceEvent) => raceEvent.data?.findRace(raceId),
    ),
  );
});

/// The event changes rarely, but reading it regularly keeps the clock of the device in sync
/// with the server and tells how fresh the timing data is.
const _raceEventRefreshInterval = Duration(minutes: 1);

class RaceEventController extends EditionResourceNotifier<RaceEvent> {
  @override
  Duration get refreshInterval => _raceEventRefreshInterval;

  @override
  Future<RaceEvent> load() {
    return ref.read(raceEventUseCaseProvider).getRaceEvent(year: editionYear);
  }
}
