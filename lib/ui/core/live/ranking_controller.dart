import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/ranking/ranking_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_resource_notifier.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides every team of the displayed edition in the order of the ranking, kept up to date.
final rankingControllerProvider =
    NotifierProvider<RankingController, LiveResource<List<Team>>>(
      RankingController.new,
    );

/// Used until the event tells at which pace its timing data changes.
const _defaultRefreshInterval = Duration(seconds: 10);

class RankingController extends EditionResourceNotifier<List<Team>> {
  @override
  Duration get refreshInterval {
    return ref.read(raceEventControllerProvider).data?.refreshInterval ??
        _defaultRefreshInterval;
  }

  @override
  Future<List<Team>> load() {
    return ref.read(rankingUseCaseProvider).getTeams(year: editionYear);
  }

  /// Two lists are never equal with `==`: their teams are compared one by one.
  @override
  bool isSameData(List<Team>? receivedData, List<Team> loadedData) =>
      listEquals(receivedData, loadedData);
}
