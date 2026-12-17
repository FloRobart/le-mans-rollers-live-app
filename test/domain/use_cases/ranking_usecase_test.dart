import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/ranking/ranking_filters.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/ranking/ranking_usecase.dart';

import '../team_fixtures.dart';

/// The selection of the teams never reads the repository.
class _UnusedTeamRepository implements TeamRepository {
  @override
  Future<List<Team>> getTeams({int? year}) => throw UnimplementedError();

  @override
  Future<TeamDetail?> getTeamDetail(String dossard, {int? year}) =>
      throw UnimplementedError();
}

void main() {
  final useCase = RankingUseCase(teamRepository: _UnusedTeamRepository());

  final teams = [
    buildTeam(
      dossard: '1',
      generalRank: 1,
      teamName: 'ROLLERBLADE MARATHON',
      category: '24h PRESTIGE',
      bestLapTime: const Duration(seconds: 342),
    ),
    buildTeam(
      dossard: '70',
      generalRank: 2,
      teamName: 'GROL VANNES',
      category: '24h PRESTIGE',
      bestLapTime: const Duration(seconds: 380),
    ),
    buildTeam(
      dossard: '112',
      generalRank: 3,
      teamName: "L'ÉQUIPE THÉORIQUEMENT PRÊTE",
      category: '24h DECOUVERTE',
      nationalityCode: 'JP',
    ),
    buildTeam(
      dossard: '1096',
      generalRank: null,
      teamName: 'CORSICA ROLLER SOLO',
      category: '24h SOLO Homme',
      bestLapTime: const Duration(seconds: 300),
    ),
    buildTeam(
      dossard: '3018',
      race: '6H',
      generalRank: 1,
      teamName: 'GROL VANNES JEUNES',
      category: '12h JEUNES',
    ),
  ];

  List<String> select({
    String? raceId = '24H',
    RankingFilters filters = const RankingFilters(),
    Set<String> favorites = const {},
  }) {
    final selectedTeams = useCase.selectTeams(
      teams: teams,
      raceId: raceId,
      filters: filters,
      favoriteDossards: favorites,
    );

    return selectedTeams.map((team) => team.dossard).toList();
  }

  group('selectTeams', () {
    test('keeps the teams of the selected race, the unranked ones last', () {
      expect(select(), ['1', '70', '112', '1096']);
      expect(select(raceId: '6H'), ['3018']);
    });

    test('finds a team from the beginning of its dossard', () {
      expect(select(filters: const RankingFilters(query: '1')), [
        '1',
        '112',
        '1096',
      ]);
      expect(select(filters: const RankingFilters(query: '11')), ['112']);
    });

    test('finds a team from a part of its name, ignoring case and accents', () {
      expect(select(filters: const RankingFilters(query: 'equipe theo')), [
        '112',
      ]);
      expect(select(filters: const RankingFilters(query: ' Vannes ')), ['70']);
    });

    test('finds teams from their category or their country code', () {
      expect(select(filters: const RankingFilters(query: 'prestige')), [
        '1',
        '70',
      ]);
      expect(select(filters: const RankingFilters(query: 'jp')), ['112']);
    });

    test('does not match the categories with digits alone', () {
      expect(select(filters: const RankingFilters(query: '24')), isEmpty);
    });

    test('filters on the category, the country and the favorites', () {
      expect(select(filters: const RankingFilters(category: '24h PRESTIGE')), [
        '1',
        '70',
      ]);
      expect(select(filters: const RankingFilters(nationalityCode: 'JP')), [
        '112',
      ]);
      expect(
        select(
          filters: const RankingFilters(favoritesOnly: true),
          favorites: {'70', '3018'},
        ),
        ['70'],
      );
    });

    test('sorts by dossard as numbers', () {
      final byDossard = useCase.selectTeams(
        teams: teams.reversed.toList(),
        raceId: '24H',
        filters: const RankingFilters(sort: RankingSort.dossard),
        favoriteDossards: const {},
      );

      expect(byDossard.map((team) => team.dossard), ['1', '70', '112', '1096']);
    });

    test('sorts by best lap, the teams without a lap time last', () {
      expect(select(filters: const RankingFilters(sort: RankingSort.bestLap)), [
        '1096',
        '1',
        '70',
        '112',
      ]);
    });
  });

  group('filter choices', () {
    test('lists the categories of the selected race', () {
      expect(useCase.listCategories(teams, '24H'), [
        '24h DECOUVERTE',
        '24h PRESTIGE',
        '24h SOLO Homme',
      ]);
    });

    test('lists the country codes of the selected race', () {
      expect(useCase.listNationalityCodes(teams, '24H'), ['FR', 'JP']);
    });
  });

  group('RankingFilters', () {
    test('counts the filters, not the search nor the sort order', () {
      const filters = RankingFilters(
        query: 'grol',
        category: '24h PRESTIGE',
        favoritesOnly: true,
        sort: RankingSort.bestLap,
      );

      expect(filters.activeFiltersCount, 2);
    });
  });
}
