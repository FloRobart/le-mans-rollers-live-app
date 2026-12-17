import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/favorites/favorites_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Favorite teams taking part in the same race, in the order of its ranking.
typedef FavoriteRaceGroup = ({String raceId, List<Team> teams});

/// Provides the favorite teams of the user grouped by race, the races in their official order.
///
/// Ranks only make sense inside a race: mixing the teams of several races in a single list
/// would display two teams ranked first.
final favoriteRaceGroupsProvider = Provider<List<FavoriteRaceGroup>>((ref) {
  final favoriteDossards = ref.watch(favoritesControllerProvider);
  final teams =
      ref.watch(rankingControllerProvider.select((ranking) => ranking.data)) ??
      const <Team>[];
  final favoriteTeams = teams
      .where((team) => favoriteDossards.contains(team.dossard))
      .toList();

  final raceGroups = <FavoriteRaceGroup>[];
  for (final raceId in ref.watch(raceIdsProvider)) {
    /* The teams come from the ranking, already sorted by rank */
    final raceTeams = favoriteTeams
        .where((team) => team.race == raceId)
        .toList();

    if (raceTeams.isNotEmpty) {
      raceGroups.add((raceId: raceId, teams: raceTeams));
    }
  }

  return raceGroups;
});
