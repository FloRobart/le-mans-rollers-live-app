import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/live_edition/live_edition_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/favorites/favorites_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the live edition to the administrators, null for everyone else.
final liveEditionViewModelProvider =
    AsyncNotifierProvider<LiveEditionViewModel, LiveEdition?>(
      LiveEditionViewModel.new,
    );

/// View model of the settings of the live edition.
///
/// The API alone decides who is an administrator: hiding the settings only avoids showing a useless screen.
class LiveEditionViewModel extends AsyncNotifier<LiveEdition?> {
  @override
  Future<LiveEdition?> build() async {
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) {
      return null;
    }

    return ref.read(liveEditionUseCaseProvider).getLiveEdition();
  }

  /// Saves the settings. Returns false when they could not be saved.
  Future<bool> save(LiveEditionSettings settings) async {
    try {
      final savedEdition = await ref
          .read(liveEditionUseCaseProvider)
          .updateLiveEdition(settings);
      state = AsyncData(savedEdition);
      _reloadDisplayedData();

      return true;
    } catch (error) {
      debugPrint('LiveEditionViewModel: unable to save the settings: $error');
      return false;
    }
  }

  /// Finds the lists of a RaceResult event, null when they could not be found.
  Future<RaceresultLists?> findRaceresultLists(String eventNumber) async {
    try {
      return await ref
          .read(liveEditionUseCaseProvider)
          .getRaceresultLists(eventNumber);
    } catch (error) {
      debugPrint('LiveEditionViewModel: unable to find the lists: $error');
      return null;
    }
  }

  /// The data on screen belongs to the previous settings.
  void _reloadDisplayedData() {
    ref.invalidate(editionsControllerProvider);
    ref.invalidate(raceEventControllerProvider);
    ref.invalidate(rankingControllerProvider);
    ref.invalidate(favoritesControllerProvider);
  }
}
