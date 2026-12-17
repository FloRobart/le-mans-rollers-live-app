import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_detail_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/teams_page_dto.dart';
import 'package:le_mans_rollers_live_app/data/models/teams/team_dto_mapper.dart';

/// A team exactly as the API sends it.
const Map<String, dynamic> _teamJson = {
  'dossard': '70',
  'pidTeam': '71',
  'race': '14H',
  'generalRank': 3,
  'teamName': 'GROL VANNES',
  'nationalityCode': 'FR',
  'category': '24h PRESTIGE Homme / Mixte',
  'categoryRank': 2,
  'lapsCount': 112,
  'distanceKm': 468.72,
  'averageSpeedKmh': 33.38,
  'totalTimeMs': 50562000,
  'lastPassageAt': '2026-06-28T10:02:45.230Z',
  'lastLapTimeMs': 542470,
  'bestLapTimeMs': 342470,
};

void main() {
  group('teams', () {
    test('reads a page of the ranking', () {
      final page = TeamsPageDto.fromJson({
        'data': [_teamJson],
        'pagination': {
          'page': 1,
          'limit': 1000,
          'totalItems': 1,
          'totalPages': 1,
          'hasNextPage': false,
          'hasPreviousPage': false,
        },
      });
      final team = page.data.single.toDomain();

      expect(page.pagination.hasNextPage, isFalse);
      expect(team.teamName, 'GROL VANNES');
      expect(
        team.totalTime,
        const Duration(hours: 14, minutes: 2, seconds: 42),
      );
      expect(team.lastPassageAt, DateTime.utc(2026, 6, 28, 10, 2, 45, 230));
      expect(
        team.bestLapTime,
        const Duration(minutes: 5, seconds: 42, milliseconds: 470),
      );
    });

    test('reads a team that is not ranked and never completed a lap', () {
      final team = TeamsPageDto.fromJson({
        'data': [
          {
            ..._teamJson,
            'generalRank': null,
            'categoryRank': null,
            'nationalityCode': null,
            'lapsCount': 0,
            'distanceKm': 0,
            'averageSpeedKmh': 0,
            'lastPassageAt': null,
            'lastLapTimeMs': null,
            'bestLapTimeMs': null,
          },
        ],
        'pagination': {'page': 1, 'totalPages': 1, 'hasNextPage': false},
      }).data.single.toDomain();

      expect(team.generalRank, isNull);
      expect(team.lastPassageAt, isNull);
      expect(team.distanceKm, 0);
    });

    test('reads a team with its laps', () {
      final teamDetail = TeamDetailDto.fromJson({
        ..._teamJson,
        'laps': [
          {
            'lapNumber': 1,
            'passageAt': '2026-06-27T20:06:49.370Z',
            'lapTimeMs': null,
          },
          {
            'lapNumber': 2,
            'passageAt': '2026-06-27T20:13:36.070Z',
            'lapTimeMs': 406700,
          },
        ],
      }).toDomain();

      expect(teamDetail.team.dossard, '70');
      expect(teamDetail.laps.map((lap) => lap.lapTime), [
        null,
        const Duration(milliseconds: 406700),
      ]);
    });
  });

  group('event', () {
    test('reads the event and measures the difference between the clocks', () {
      final raceEvent = RaceEventDto.fromJson(const {
        'id': '24h-rollers-2026',
        'year': 2026,
        'name': '24 Heures Rollers',
        'isLive': true,
        'serverTime': '2026-06-27T21:00:05.000Z',
        'lastUpdatedAt': '2026-06-27T21:00:00.000Z',
        'refreshIntervalSeconds': 10,
        'lapLengthKm': 4.185,
        'races': [
          {
            'id': '14H',
            'startAt': '2026-06-27T20:00:02.830Z',
            'durationMs': 50400000,
            'teamsCount': 434,
          },
          {'id': 'Relay', 'startAt': null, 'durationMs': null, 'teamsCount': 3},
        ],
      }).toDomain(receivedAround: DateTime.utc(2026, 6, 27, 21));

      expect(raceEvent.year, 2026);
      expect(raceEvent.isLive, isTrue);

      /* The server is 5 seconds ahead of the device */
      expect(raceEvent.clockOffset, const Duration(seconds: 5));
      expect(raceEvent.refreshInterval, const Duration(seconds: 10));
      expect(
        raceEvent.findRace('14H')?.endAt,
        DateTime.utc(2026, 6, 28, 10, 0, 2, 830),
      );
      expect(raceEvent.findRace('Relay')?.endAt, isNull);
      expect(raceEvent.findRace('6H'), isNull);
    });
  });

  group('editions', () {
    test('reads the editions, the most recent first', () {
      final editions = EditionsDto.fromJson(const {
        'data': [
          {'year': 2026, 'name': '24 Heures Rollers', 'isLive': true},
          {'year': 2025, 'name': '24 Heures Rollers 2025', 'isLive': false},
        ],
      }).data.map((edition) => edition.toDomain()).toList();

      expect(editions.map((edition) => edition.year), [2026, 2025]);
      expect(editions.map((edition) => edition.isLive), [true, false]);
      expect(editions.last.name, '24 Heures Rollers 2025');
    });
  });
}
