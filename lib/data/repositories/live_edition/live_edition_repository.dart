import 'package:le_mans_rollers_live_app/data/repositories/live_edition/live_edition_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/live_edition/live_edition_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/live_edition/live_edition_api_client.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [LiveEditionRepository].
final liveEditionRepositoryProvider = Provider<LiveEditionRepository>((ref) {
  final remote = LiveEditionRepositoryRemote(
    liveEditionApiClient: ref.read(liveEditionApiClientProvider),
  );

  return LiveEditionRepositoryImpl(remote: remote);
});

/// Repository interface for the live edition, reserved to the administrators.
abstract class LiveEditionRepository {
  /// Gets the live edition, null when the signed in user is not an administrator.
  Future<LiveEdition?> getLiveEdition();

  /// Changes the settings of the live edition for every user of the application.
  Future<LiveEdition> updateLiveEdition(LiveEditionSettings settings);

  /// Finds the lists of a RaceResult event from its number.
  Future<RaceresultLists> getRaceresultLists(String eventNumber);
}
