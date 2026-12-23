import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/view_models/live_edition_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/live_edition/widgets/live_edition_screen.dart';

const _previousRankingUrl = 'https://my4.raceresult.com/409130/results/list';
final _newLists = RaceresultLists(
  eventName: '24H Rollers 2027',
  raceDate: DateTime(2027, 7, 10),
  rankingUrl: 'https://my4.raceresult.com/500000/results/list',
  lapsUrl: 'https://my4.raceresult.com/500000/details1/view',
);

final _liveEdition = LiveEdition(
  settings: LiveEditionSettings(
    eventId: '24h-rollers-2026',
    eventName: '24 Heures Rollers',
    raceDate: DateTime(2026, 7, 11),
    rankingUrl: _previousRankingUrl,
    lapsUrl: '',
  ),
  timingState: TimingState.over,
  teamsCount: 0,
);

/// Replaces the API: remembers what the screen asks for.
class _FakeLiveEditionViewModel extends LiveEditionViewModel {
  _FakeLiveEditionViewModel(this.liveEdition);

  final LiveEdition? liveEdition;
  LiveEditionSettings? savedSettings;
  String? searchedEventNumber;

  @override
  Future<LiveEdition?> build() async => liveEdition;

  @override
  Future<bool> save(LiveEditionSettings settings) async {
    savedSettings = settings;
    return true;
  }

  @override
  Future<RaceresultLists?> findRaceresultLists(String eventNumber) async {
    searchedEventNumber = eventNumber;
    return _newLists;
  }
}

Future<_FakeLiveEditionViewModel> _pumpScreen(
  WidgetTester tester,
  LiveEdition? liveEdition,
) async {
  final viewModel = _FakeLiveEditionViewModel(liveEdition);

  /* Tall enough to display the whole form without scrolling */
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [liveEditionViewModelProvider.overrideWith(() => viewModel)],
      child: const MaterialApp(
        locale: Locale('fr'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: LiveEditionScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();

  return viewModel;
}

Finder _field(String label) => find.widgetWithText(TextFormField, label);

/// Picks the same day of the next year in the calendar.
Future<void> _pickNextYear(WidgetTester tester) async {
  await tester.tap(find.byIcon(Icons.calendar_today_rounded));
  await tester.pumpAndSettle();
  await tester.tap(find.text('juillet 2026'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('2027'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('OK'));
  await tester.pumpAndSettle();
}

void main() {
  group('LiveEditionScreen', () {
    testWidgets('is closed to the users who are not administrators', (
      tester,
    ) async {
      await _pumpScreen(tester, null);

      expect(find.text('Réservé aux administrateurs'), findsOneWidget);
      expect(find.byType(TextFormField), findsNothing);
    });

    testWidgets('fills the whole edition from the address of the event', (
      tester,
    ) async {
      final viewModel = await _pumpScreen(tester, _liveEdition);

      await tester.enterText(
        _field("Numéro ou adresse RaceResult"),
        'https://my.raceresult.com/500000/results',
      );
      await tester.tap(find.text('Remplir depuis RaceResult'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Enregistrer'));
      await tester.pumpAndSettle();

      /* Everything was replaced: the confirmation has nothing to warn about */
      expect(find.textContaining('Attention'), findsNothing);
      await tester.tap(find.text('Confirmer'));
      await tester.pumpAndSettle();

      expect(viewModel.savedSettings?.raceDate, _newLists.raceDate);
      expect(viewModel.savedSettings?.eventId, '24h-rollers-2027');
      expect(viewModel.searchedEventNumber, '500000');
      expect(viewModel.savedSettings?.rankingUrl, _newLists.rankingUrl);
      expect(viewModel.savedSettings?.lapsUrl, _newLists.lapsUrl);
    });

    testWidgets('warns about the address left unchanged for a new year', (
      tester,
    ) async {
      final viewModel = await _pumpScreen(tester, _liveEdition);

      await _pickNextYear(tester);
      await tester.tap(find.text('Enregistrer'));
      await tester.pumpAndSettle();

      expect(find.text("Passer à l'édition 2027 ?"), findsOneWidget);
      expect(
        find.text(
          'Attention, ces champs sont encore ceux de 2026 : Adresse du classement.',
        ),
        findsOneWidget,
      );
      expect(viewModel.savedSettings, isNull);

      await tester.tap(find.text('Confirmer'));
      await tester.pumpAndSettle();

      expect(viewModel.savedSettings?.raceDate, DateTime(2027, 7, 11));
      expect(viewModel.savedSettings?.eventId, '24h-rollers-2027');
    });

    testWidgets('refuses an address outside of RaceResult', (tester) async {
      final viewModel = await _pumpScreen(tester, _liveEdition);

      await tester.enterText(
        _field('Adresse du classement'),
        'https://raceresult.com.example.com/list',
      );
      await tester.tap(find.text('Enregistrer'));
      await tester.pumpAndSettle();

      expect(
        find.text('Adresse https:// de raceresult.com attendue'),
        findsOneWidget,
      );
      expect(viewModel.savedSettings, isNull);
    });
  });
}
