import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_insights.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_gaps_card.dart';

import '../../../domain/team_fixtures.dart';

const _dossard = '1062';
const _timeExplanation =
    'Temps entre les derniers passages des deux équipes sur la ligne';
const _lapsExplanation = "Nombre de tours d'écart entre les deux équipes";

/// Gap to a neighbor in the same lap.
TeamGap _timeGap(Duration timeDifference) {
  return TeamGap(
    neighbor: buildTeam(dossard: '1054'),
    lapsDifference: 0,
    timeDifference: timeDifference,
  );
}

/// Displays the gaps of the team to its neighbors, in the given language.
Future<void> _pumpTeamGapsCard(
  WidgetTester tester,
  TeamGaps gaps, {
  String languageCode = 'fr',
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [teamGapsProvider(_dossard).overrideWithValue(gaps)],
      child: MaterialApp(
        locale: Locale(languageCode),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(body: TeamGapsCard(dossard: _dossard)),
      ),
    ),
  );
}

void main() {
  group('TeamGapsCard', () {
    testWidgets(
      'shows the tenths of a second between teams skating in the same pack',
      (tester) async {
        await _pumpTeamGapsCard(
          tester,
          TeamGaps(
            ahead: _timeGap(const Duration(milliseconds: 312)),
            behind: _timeGap(
              const Duration(minutes: 1, seconds: 5, milliseconds: 200),
            ),
          ),
        );

        expect(find.text('0,3 s'), findsOneWidget);
        expect(find.text('1 min 05 s'), findsOneWidget);
        expect(find.byTooltip('$_timeExplanation\n0 s 312 ms'), findsOneWidget);
        expect(
          find.byTooltip('$_timeExplanation\n1 min 5 s 200 ms'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'shows the laps between teams in different laps, and the hours of a long gap',
      (tester) async {
        await _pumpTeamGapsCard(
          tester,
          TeamGaps(
            ahead: TeamGap(
              neighbor: buildTeam(dossard: '1054'),
              lapsDifference: 2,
              timeDifference: null,
            ),
            behind: _timeGap(const Duration(hours: 1, minutes: 2, seconds: 5)),
          ),
        );

        expect(find.text('2 tours'), findsOneWidget);
        expect(find.byTooltip(_lapsExplanation), findsOneWidget);
        expect(find.text('1 h 02 min 05 s'), findsOneWidget);
      },
    );

    testWidgets('tells apart a tie from teams crossing the line side by side', (
      tester,
    ) async {
      await _pumpTeamGapsCard(
        tester,
        TeamGaps(
          ahead: _timeGap(Duration.zero),
          behind: _timeGap(const Duration(milliseconds: 42)),
        ),
      );

      expect(find.text('Ex æquo'), findsOneWidget);
      expect(find.text('0,04 s'), findsOneWidget);
    });

    testWidgets('never shows a gap of a few milliseconds as a tie', (
      tester,
    ) async {
      await _pumpTeamGapsCard(
        tester,
        TeamGaps(
          ahead: _timeGap(const Duration(milliseconds: 4)),
          behind: null,
        ),
      );

      expect(find.text('< 0,01 s'), findsOneWidget);
    });

    testWidgets(
      'writes the tenths with the decimal separator of the language',
      (tester) async {
        await _pumpTeamGapsCard(
          tester,
          TeamGaps(
            ahead: _timeGap(const Duration(milliseconds: 312)),
            behind: null,
          ),
          languageCode: 'en',
        );

        expect(find.text('0.3 s'), findsOneWidget);
      },
    );
  });
}
