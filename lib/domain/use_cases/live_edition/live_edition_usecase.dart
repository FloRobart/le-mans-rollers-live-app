import 'package:le_mans_rollers_live_app/data/repositories/live_edition/live_edition_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [LiveEditionUseCase].
final liveEditionUseCaseProvider = Provider<LiveEditionUseCase>((ref) {
  return LiveEditionUseCase(
    liveEditionRepository: ref.read(liveEditionRepositoryProvider),
  );
});

/// Use case for the settings of the live edition, reserved to the administrators.
class LiveEditionUseCase {
  const LiveEditionUseCase({required this.liveEditionRepository});

  final LiveEditionRepository liveEditionRepository;

  /// Gets the live edition, null when the signed in user is not an administrator.
  Future<LiveEdition?> getLiveEdition() {
    return liveEditionRepository.getLiveEdition();
  }

  /// Changes the settings of the live edition for every user of the application.
  Future<LiveEdition> updateLiveEdition(LiveEditionSettings settings) {
    return liveEditionRepository.updateLiveEdition(settings);
  }

  /// Finds the lists of a RaceResult event from its number.
  Future<RaceresultLists> getRaceresultLists(String eventNumber) {
    return liveEditionRepository.getRaceresultLists(eventNumber);
  }
}
