import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/data/repositories/teams/team_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/team_detail/team_detail_usecase.dart';

import '../team_fixtures.dart';

/// The computations never read the repository.
class _UnusedTeamRepository implements TeamRepository {
  @override
  Future<List<Team>> getTeams({int? year}) => throw UnimplementedError();

  @override
  Future<TeamDetail?> getTeamDetail(String dossard, {int? year}) =>
      throw UnimplementedError();
}

void main() {
  final useCase = TeamDetailUseCase(teamRepository: _UnusedTeamRepository());

  group('computeLapStatistics', () {
    test('knows nothing about a team without any lap', () {
      final statistics = useCase.computeLapStatistics(const []);

      expect(statistics.averageLapTime, isNull);
      expect(statistics.expectedLapTime, isNull);
      expect(statistics.lastLapDelta, isNull);
    });

    test(
      'computes the average lap and the difference between the two last laps',
      () {
        final statistics = useCase.computeLapStatistics(
          buildLaps([360, 380, 370]),
        );

        expect(statistics.averageLapTime, const Duration(seconds: 370));
        expect(statistics.lastLapDelta, const Duration(seconds: -10));
      },
    );

    test('leaves the breaks out of the average lap', () {
      /* The 2 hours lap is a night break, not the pace of the team */
      final statistics = useCase.computeLapStatistics(
        buildLaps([360, 380, 7200, 370]),
      );

      expect(statistics.averageLapTime, const Duration(seconds: 370));
    });

    test(
      'expects the next lap to last like the recent ones, whatever happened earlier',
      () {
        /* The team slowed down: its 5 last laps are 400, 410, 420, 405 and 415 seconds */
        final statistics = useCase.computeLapStatistics(
          buildLaps([300, 300, 300, 400, 410, 420, 405, 415]),
        );

        expect(statistics.expectedLapTime, const Duration(seconds: 410));
      },
    );

    test('ignores the laps whose time is unknown', () {
      final statistics = useCase.computeLapStatistics(
        buildLaps([null, 360, 380]),
      );

      expect(statistics.averageLapTime, const Duration(seconds: 370));
      expect(statistics.lastLapDelta, const Duration(seconds: 20));
    });
  });

  group('estimateNextPassage', () {
    test('adds the expected lap time to the start of the lap in progress', () {
      final statistics = useCase.computeLapStatistics(
        buildLaps([360, 360, 360]),
      );

      expect(
        useCase.estimateNextPassage(raceStart, statistics),
        raceStart.add(const Duration(seconds: 360)),
      );
    });

    test(
      'cannot estimate anything without a pace or without a lap in progress',
      () {
        final unknownPace = useCase.computeLapStatistics(const []);
        final knownPace = useCase.computeLapStatistics(buildLaps([360]));

        expect(useCase.estimateNextPassage(raceStart, unknownPace), isNull);
        expect(useCase.estimateNextPassage(null, knownPace), isNull);
      },
    );
  });

  group('computeGaps', () {
    final leader = buildTeam(
      dossard: '1',
      generalRank: 1,
      lapsCount: 20,
      lastPassageAt: raceStart.add(const Duration(minutes: 120)),
    );
    final second = buildTeam(
      dossard: '2',
      generalRank: 2,
      lapsCount: 20,
      lastPassageAt: raceStart.add(const Duration(minutes: 121, seconds: 30)),
    );
    final third = buildTeam(
      dossard: '3',
      generalRank: 3,
      lapsCount: 18,
      lastPassageAt: raceStart.add(const Duration(minutes: 119)),
    );
    final otherRace = buildTeam(
      dossard: '9',
      race: '6H',
      generalRank: 1,
      lapsCount: 20,
    );
    final teams = [third, otherRace, leader, second];

    test('measures in time the gap between two teams in the same lap', () {
      final gaps = useCase.computeGaps(second, teams);

      expect(gaps.ahead?.neighbor.dossard, '1');
      expect(gaps.ahead?.lapsDifference, 0);
      expect(gaps.ahead?.timeDifference, const Duration(seconds: 90));
    });

    test('measures in laps the gap between two teams in different laps', () {
      final gaps = useCase.computeGaps(second, teams);

      expect(gaps.behind?.neighbor.dossard, '3');
      expect(gaps.behind?.lapsDifference, 2);
      expect(gaps.behind?.timeDifference, isNull);
    });

    test('finds nobody ahead of the leader nor behind the last team', () {
      expect(useCase.computeGaps(leader, teams).ahead, isNull);
      expect(useCase.computeGaps(third, teams).behind, isNull);
    });

    test('only compares the teams of the same race', () {
      final gaps = useCase.computeGaps(otherRace, teams);

      expect(gaps.ahead, isNull);
      expect(gaps.behind, isNull);
    });
  });
}
