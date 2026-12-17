import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/live_lap_card.dart';

import '../../../domain/team_fixtures.dart';

final _race = Race(
  id: '24H',
  startAt: raceStart,
  duration: const Duration(hours: 24),
  teamsCount: 1,
);

/// A team that completed its 23rd lap five minutes before the finish.
final _team = buildTeam(
  race: '24H',
  lapsCount: 23,
  lastPassageAt: raceStart.add(const Duration(hours: 23, minutes: 55)),
);

/// Displays the title of the lap in progress of the team, at the moment [now].
Future<void> _pumpCurrentLapTitle(WidgetTester tester, DateTime now) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        raceProvider(_race.id).overrideWithValue(_race),
        liveClockProvider.overrideWithValue(
          LiveClock(readDeviceTime: () => now),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('fr'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: CurrentLapTitle(team: _team)),
      ),
    ),
  );
}

void main() {
  group('CurrentLapTitle', () {
    testWidgets(
      'titles the lap in progress with its number while the race is running',
      (tester) async {
        await _pumpCurrentLapTitle(
          tester,
          raceStart.add(const Duration(hours: 23, minutes: 58)),
        );

        expect(find.text('TOUR EN COURS · TOUR 24'), findsOneWidget);
      },
    );

    testWidgets('shows no lap in progress once the race is finished', (
      tester,
    ) async {
      await _pumpCurrentLapTitle(
        tester,
        raceStart.add(const Duration(hours: 24, minutes: 1)),
      );

      expect(find.textContaining('TOUR EN COURS'), findsNothing);
    });
  });
}
