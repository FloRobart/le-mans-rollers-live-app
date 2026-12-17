import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/ranking/ranking_filters.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/utils/text_normalizer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [RankingUseCase].
final rankingUseCaseProvider = Provider<RankingUseCase>((ref) {
  return RankingUseCase(teamRepository: ref.read(teamRepositoryProvider));
});

final _digitsOnlyPattern = RegExp(r'^\d+$');

/// Use case for the ranking: loading the teams, then narrowing and ordering them on the device.
///
/// The whole ranking is loaded once per refresh. Searching and filtering locally makes them
/// instantaneous, even on the saturated network of a race track.
class RankingUseCase {
  const RankingUseCase({required this.teamRepository});

  final TeamRepository teamRepository;

  /*=====*/
  /* GET */
  /*=====*/
  /// Gets every team of an edition, in the order of the ranking. Without [year], the live edition is read.
  Future<List<Team>> getTeams({int? year}) {
    return teamRepository.getTeams(year: year);
  }

  /*========*/
  /* SELECT */
  /*========*/
  /// Keeps the teams of the race [raceId] matching [filters], in the requested order.
  List<Team> selectTeams({
    required List<Team> teams,
    required String? raceId,
    required RankingFilters filters,
    required Set<String> favoriteDossards,
  }) {
    final query = normalizeText(filters.query);

    final selectedTeams = teams.where((team) {
      return (raceId == null || team.race == raceId) &&
          (filters.category == null || team.category == filters.category) &&
          (filters.nationalityCode == null ||
              team.nationalityCode == filters.nationalityCode) &&
          (!filters.favoritesOnly || favoriteDossards.contains(team.dossard)) &&
          (query.isEmpty || _matchesQuery(team, query));
    }).toList();

    return selectedTeams..sort(_comparatorOf(filters.sort));
  }

  /// Lists the categories of the race [raceId], in alphabetical order.
  List<String> listCategories(List<Team> teams, String? raceId) {
    final categories = _teamsOfRace(
      teams,
      raceId,
    ).map((team) => team.category).toSet();

    return categories.toList()..sort();
  }

  /// Lists the country codes of the teams of the race [raceId], in alphabetical order.
  List<String> listNationalityCodes(List<Team> teams, String? raceId) {
    final nationalityCodes = _teamsOfRace(
      teams,
      raceId,
    ).map((team) => team.nationalityCode).whereType<String>().toSet();

    return nationalityCodes.toList()..sort();
  }

  /*=========*/
  /* HELPERS */
  /*=========*/
  Iterable<Team> _teamsOfRace(List<Team> teams, String? raceId) {
    return teams.where((team) => raceId == null || team.race == raceId);
  }

  /// Tells whether a team matches the text typed by the user: the beginning of its dossard,
  /// a part of its name, a part of its category or its country code.
  bool _matchesQuery(Team team, String query) {
    final matchesDossardOrName =
        normalizeText(team.dossard).startsWith(query) ||
        normalizeText(team.teamName).contains(query);

    /* Digits alone are a dossard being typed: matching the categories ("12h ...") would bury it under a whole race */
    if (matchesDossardOrName || _digitsOnlyPattern.hasMatch(query)) {
      return matchesDossardOrName;
    }

    return normalizeText(team.category).contains(query) ||
        normalizeText(team.nationalityCode ?? '') == query;
  }

  Comparator<Team> _comparatorOf(RankingSort sort) {
    switch (sort) {
      case RankingSort.rank:
        return (first, second) =>
            _compareNullsLast(first.generalRank, second.generalRank);
      case RankingSort.dossard:
        return _compareDossards;
      case RankingSort.bestLap:
        return (first, second) =>
            _compareNullsLast(first.bestLapTime, second.bestLapTime);
      case RankingSort.lastLap:
        return (first, second) =>
            _compareNullsLast(first.lastLapTime, second.lastLapTime);
    }
  }

  /// Compares two values, a missing value always coming after a known one.
  int _compareNullsLast<T extends Comparable<T>>(T? first, T? second) {
    if (first == null || second == null) {
      return (first == null ? 1 : 0) - (second == null ? 1 : 0);
    }

    return first.compareTo(second);
  }

  /// Compares two dossards as numbers when both are numbers, so that "70" comes before "112".
  int _compareDossards(Team first, Team second) {
    final firstNumber = int.tryParse(first.dossard);
    final secondNumber = int.tryParse(second.dossard);

    if (firstNumber != null && secondNumber != null) {
      return firstNumber.compareTo(secondNumber);
    }

    return first.dossard.compareTo(second.dossard);
  }
}
