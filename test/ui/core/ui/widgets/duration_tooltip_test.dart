import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';

/// Displays a time with its tooltip, in French.
Future<void> _pumpDurationTooltip(
  WidgetTester tester,
  DurationTooltip durationTooltip,
) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('fr'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(body: durationTooltip),
    ),
  );
}

void main() {
  group('DurationTooltip', () {
    testWidgets('spells out a lap time with all its units', (tester) async {
      await _pumpDurationTooltip(
        tester,
        const DurationTooltip(
          duration: Duration(minutes: 40, seconds: 38, milliseconds: 270),
          child: Text('40:38.27'),
        ),
      );

      expect(find.byTooltip('40 min 38 s 270 ms'), findsOneWidget);
    });

    testWidgets(
      'shows the hours, and drops the milliseconds of a time displayed to the second',
      (tester) async {
        await _pumpDurationTooltip(
          tester,
          const DurationTooltip(
            duration: Duration(
              hours: 2,
              minutes: 32,
              seconds: 40,
              milliseconds: 900,
            ),
            withMilliseconds: false,
            child: Text('2:32:40'),
          ),
        );

        expect(find.byTooltip('2 h 32 min 40 s'), findsOneWidget);
      },
    );

    testWidgets(
      'keeps the sign of a difference between two laps, under its meaning',
      (tester) async {
        await _pumpDurationTooltip(
          tester,
          const DurationTooltip(
            duration: Duration(seconds: -3, milliseconds: -400),
            isSigned: true,
            meaning: 'Écart',
            child: Text('−3.4 s'),
          ),
        );

        expect(find.byTooltip('Écart\n−3 s 400 ms'), findsOneWidget);
      },
    );

    testWidgets('adds nothing when the time is unknown', (tester) async {
      await _pumpDurationTooltip(
        tester,
        const DurationTooltip(duration: null, child: Text('–')),
      );

      expect(find.byType(Tooltip), findsNothing);
    });
  });
}
