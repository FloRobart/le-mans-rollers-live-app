import 'package:le_mans_rollers_live_app/domain/models/ranking/ranking_filters.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/ranking/ranking_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/favorites/favorites_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/*=======*/
/* Races */
/*=======*/
/// Provides the identifiers of the races of the event, in their official order.
final raceIdsProvider = Provider<List<String>>((ref) {
  final races = ref.watch(
    raceEventControllerProvider.select((raceEvent) => raceEvent.data?.races),
  );
  if (races != null) {
    return races.map((race) => race.id).toList();
  }

  /* The ranking may be loaded before the event: the races are then the ones the teams take part in */
  final teams =
      ref.watch(rankingControllerProvider.select((ranking) => ranking.data)) ??
      const <Team>[];

  return teams.map((team) => team.race).toSet().toList();
});

/// Provides the race explicitly chosen by the user, null while no race was chosen.
final chosenRaceIdProvider = NotifierProvider<ChosenRaceController, String?>(
  ChosenRaceController.new,
);

class ChosenRaceController extends Notifier<String?> {
  @override
  String? build() => null;

  /// Displays the ranking of another race.
  void chooseRace(String raceId) {
    if (raceId == state) {
      return;
    }

    state = raceId;

    /* Categories differ from one race to another: a filter of the previous race would hide every team */
    ref.read(rankingFiltersProvider.notifier).resetFilters();
  }
}

/// Provides the race whose ranking is displayed: the one chosen by the user, the first race otherwise.
final selectedRaceIdProvider = Provider<String?>((ref) {
  final raceIds = ref.watch(raceIdsProvider);
  final chosenRaceId = ref.watch(chosenRaceIdProvider);

  if (chosenRaceId != null && raceIds.contains(chosenRaceId)) {
    return chosenRaceId;
  }

  return raceIds.isEmpty ? null : raceIds.first;
});

/*=========*/
/* Filters */
/*=========*/
/// Provides the criteria chosen by the user to narrow and order the ranking.
final rankingFiltersProvider =
    NotifierProvider<RankingFiltersController, RankingFilters>(
      RankingFiltersController.new,
    );

class RankingFiltersController extends Notifier<RankingFilters> {
  @override
  RankingFilters build() {
    /* The categories and the countries differ from one edition to another: a filter of the previous one would hide every team */
    ref.listen(selectedEditionProvider, (_, _) => resetFilters());

    return const RankingFilters();
  }

  void setQuery(String query) => state = state.copyWith(query: query);

  void setCategory(String? category) =>
      state = state.copyWith(category: category);

  void setNationalityCode(String? nationalityCode) =>
      state = state.copyWith(nationalityCode: nationalityCode);

  void setFavoritesOnly(bool favoritesOnly) =>
      state = state.copyWith(favoritesOnly: favoritesOnly);

  void setSort(RankingSort sort) => state = state.copyWith(sort: sort);

  /// Removes every filter. The search and the sort order are kept: they are not filters set in the filter panel.
  void resetFilters() {
    state = RankingFilters(query: state.query, sort: state.sort);
  }
}

/*=======*/
/* Teams */
/*=======*/
final _allTeamsProvider = Provider<List<Team>>((ref) {
  return ref.watch(
        rankingControllerProvider.select((ranking) => ranking.data),
      ) ??
      const <Team>[];
});

/// Provides the teams displayed in the ranking: the ones of the selected race matching the filters.
///
/// It is computed again only when the teams, the selected race or the filters change.
final visibleTeamsProvider = Provider<List<Team>>((ref) {
  final filters = ref.watch(rankingFiltersProvider);

  /* The favorites are only watched when they are needed: starring a team does not recompute an unfiltered ranking */
  final favoriteDossards = filters.favoritesOnly
      ? ref.watch(favoritesControllerProvider)
      : const <String>{};

  return ref
      .watch(rankingUseCaseProvider)
      .selectTeams(
        teams: ref.watch(_allTeamsProvider),
        raceId: ref.watch(selectedRaceIdProvider),
        filters: filters,
        favoriteDossards: favoriteDossards,
      );
});

/// Provides the categories the user can filter the selected race on.
final availableCategoriesProvider = Provider<List<String>>((ref) {
  return ref
      .watch(rankingUseCaseProvider)
      .listCategories(
        ref.watch(_allTeamsProvider),
        ref.watch(selectedRaceIdProvider),
      );
});

/// Provides the country codes the user can filter the selected race on.
final availableNationalityCodesProvider = Provider<List<String>>((ref) {
  return ref
      .watch(rankingUseCaseProvider)
      .listNationalityCodes(
        ref.watch(_allTeamsProvider),
        ref.watch(selectedRaceIdProvider),
      );
});
