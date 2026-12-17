import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/live_timing/live_timing_usecase.dart';

import '../team_fixtures.dart';

void main() {
  const useCase = LiveTimingUseCase();

  final race = Race(
    id: '24H',
    startAt: raceStart,
    duration: const Duration(hours: 24),
    teamsCount: 1,
  );
  final lastPassageAt = raceStart.add(const Duration(hours: 2));
  final team = buildTeam(lastPassageAt: lastPassageAt);

  group('Race.phaseAt', () {
    test('follows the start and the end of the race', () {
      expect(
        race.phaseAt(raceStart.subtract(const Duration(seconds: 1))),
        RacePhase.notStarted,
      );
      expect(race.phaseAt(raceStart), RacePhase.running);
      expect(
        race.phaseAt(raceStart.add(const Duration(hours: 24))),
        RacePhase.finished,
      );
    });

    test('considers a race without a known start or duration as running', () {
      const unknownRace = Race(
        id: '24H',
        startAt: null,
        duration: null,
        teamsCount: 1,
      );

      expect(unknownRace.phaseAt(raceStart), RacePhase.running);
    });
  });

  group('currentLapElapsed', () {
    test('counts from the last passage of the team', () {
      final now = lastPassageAt.add(const Duration(minutes: 4, seconds: 12));

      expect(
        useCase.currentLapElapsed(team, race, now),
        const Duration(minutes: 4, seconds: 12),
      );
    });

    test('counts from the start of the race for a team in its first lap', () {
      final teamInFirstLap = buildTeam(lapsCount: 0);
      final now = raceStart.add(const Duration(minutes: 3));

      expect(
        useCase.currentLapElapsed(teamInFirstLap, race, now),
        const Duration(minutes: 3),
      );
    });

    test(
      'has no lap in progress before the start nor after the end of the race',
      () {
        expect(
          useCase.currentLapElapsed(
            team,
            race,
            raceStart.subtract(const Duration(minutes: 1)),
          ),
          isNull,
        );
        expect(
          useCase.currentLapElapsed(
            team,
            race,
            raceStart.add(const Duration(hours: 25)),
          ),
          isNull,
        );
      },
    );

    test('hides a lap that would last for more than a day', () {
      const endlessRace = Race(
        id: '24H',
        startAt: null,
        duration: null,
        teamsCount: 1,
      );
      final monthsLater = lastPassageAt.add(const Duration(days: 90));

      expect(useCase.currentLapElapsed(team, endlessRace, monthsLater), isNull);
    });

    test('keeps counting for a team whose race is unknown', () {
      final now = lastPassageAt.add(const Duration(minutes: 1));

      expect(
        useCase.currentLapElapsed(team, null, now),
        const Duration(minutes: 1),
      );
    });
  });
}
