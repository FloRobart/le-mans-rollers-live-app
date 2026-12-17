import 'package:le_mans_rollers_live_app/data/repositories/race_events/race_event_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [RaceEventUseCase].
final raceEventUseCaseProvider = Provider<RaceEventUseCase>((ref) {
  return RaceEventUseCase(
    raceEventRepository: ref.read(raceEventRepositoryProvider),
  );
});

/// Use case for the event followed by the application.
class RaceEventUseCase {
  const RaceEventUseCase({required this.raceEventRepository});

  final RaceEventRepository raceEventRepository;

  /// Gets an edition of the event with its races. Without [year], the live edition is returned.
  Future<RaceEvent> getRaceEvent({int? year}) {
    return raceEventRepository.getRaceEvent(year: year);
  }
}
