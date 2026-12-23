// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navRanking => 'Rangliste';

  @override
  String get navFavorites => 'Favoriten';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get searchHint => 'Team oder Startnummer suchen';

  @override
  String get searchClear => 'Suche löschen';

  @override
  String get filtersTitle => 'Filter';

  @override
  String get filterCategory => 'Kategorie';

  @override
  String get filterNationality => 'Land';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterFavoritesOnly => 'Nur Favoriten';

  @override
  String get filtersReset => 'Zurücksetzen';

  @override
  String get sortTitle => 'Sortieren nach';

  @override
  String get sortRank => 'Platz';

  @override
  String get sortBib => 'Startnummer';

  @override
  String get sortBestLap => 'Beste Runde';

  @override
  String get sortLastLap => 'Letzte Runde';

  @override
  String get noTeamFound => 'Kein Team gefunden';

  @override
  String get noTeamFoundHint =>
      'Versuchen Sie eine andere Suche oder setzen Sie die Filter zurück.';

  @override
  String teamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teams',
      one: '1 Team',
      zero: 'Kein Team',
    );
    return '$_temp0';
  }

  @override
  String get raceLive => 'LIVE';

  @override
  String get raceFinished => 'Beendet';

  @override
  String get raceNotStarted => 'Nicht gestartet';

  @override
  String get raceElapsed => 'Rennzeit';

  @override
  String get raceRemaining => 'Verbleibend';

  @override
  String get raceStartsIn => 'Start in';

  @override
  String get editionSelectorTooltip => 'Jahr auswählen';

  @override
  String get editionLive => 'Live';

  @override
  String lastUpdate(String time) {
    return 'Aktualisiert um $time';
  }

  @override
  String connectionLost(String time) {
    return 'Verbindung unterbrochen. Daten von $time.';
  }

  @override
  String timingStale(String time) {
    return 'Die Zeitmessung hat seit $time keine Aktualisierung gesendet.';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get loadingError => 'Daten konnten nicht geladen werden';

  @override
  String get loadingErrorHint =>
      'Prüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get generalRank => 'Gesamtplatz';

  @override
  String get categoryRank => 'Kategorieplatz';

  @override
  String get bib => 'Startnummer';

  @override
  String get laps => 'Runden';

  @override
  String lapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '1 Runde',
      zero: 'Keine Runde',
    );
    return '$_temp0';
  }

  @override
  String get distance => 'Distanz';

  @override
  String get averageSpeed => 'Durchschnittstempo';

  @override
  String get totalTime => 'Rennzeit';

  @override
  String get lastLap => 'Letzte Runde';

  @override
  String get bestLap => 'Beste Runde';

  @override
  String get averageLap => 'Durchschnittsrunde';

  @override
  String get currentLap => 'Aktuelle Runde';

  @override
  String get unitKilometers => 'km';

  @override
  String get unitKilometersPerHour => 'km/h';

  @override
  String get unitHours => 'h';

  @override
  String get unitMinutes => 'min';

  @override
  String get unitSeconds => 's';

  @override
  String get unitMilliseconds => 'ms';

  @override
  String get teamNotFound => 'Team nicht gefunden';

  @override
  String teamNotFoundHint(String bib) {
    return 'Kein Team trägt die Startnummer $bib.';
  }

  @override
  String get lapHistory => 'Rundenverlauf';

  @override
  String get lapChartTitle => 'Rundenzeiten';

  @override
  String lapNumber(int number) {
    return 'Runde $number';
  }

  @override
  String get lapColumn => 'Runde';

  @override
  String get passageColumn => 'Durchfahrt';

  @override
  String get lapTimeColumn => 'Rundenzeit';

  @override
  String get deltaColumn => 'Differenz';

  @override
  String get noLapYet => 'Noch keine Runde absolviert';

  @override
  String get coachMode => 'Coach-Modus';

  @override
  String get addFavorite => 'Zu Favoriten hinzufügen';

  @override
  String get removeFavorite => 'Aus Favoriten entfernen';

  @override
  String get leader => 'Führend';

  @override
  String get teamAhead => 'Team davor';

  @override
  String get teamBehind => 'Team dahinter';

  @override
  String gapLaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden',
      one: '1 Runde',
    );
    return '$_temp0';
  }

  @override
  String get gapTimeTooltip =>
      'Zeit zwischen den letzten Durchfahrten der beiden Teams an der Linie';

  @override
  String get gapLapsTooltip => 'Anzahl der Runden zwischen den beiden Teams';

  @override
  String get gapTied => 'Gleichauf';

  @override
  String get nextPassage => 'Nächste Durchfahrt';

  @override
  String nextPassageIn(String duration) {
    return 'erwartet in $duration';
  }

  @override
  String nextPassageLate(String duration) {
    return '$duration überfällig';
  }

  @override
  String get lastLaps => 'Letzte Runden';

  @override
  String get screenStaysOn =>
      'Im Coach-Modus bleibt der Bildschirm eingeschaltet.';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptyHint =>
      'Tippen Sie auf den Stern eines Teams, um ihm hier zu folgen.';

  @override
  String get favoritesSignInHint =>
      'Melden Sie sich an, um Ihre Favoriten nach dem Verlassen der App zu behalten.';

  @override
  String get favoriteSaveError =>
      'Der Favorit konnte nicht gespeichert werden. Bitte versuchen Sie es erneut.';

  @override
  String get favoritesLiveEditionOnlyTitle =>
      'Favoriten gelten für die laufende Ausgabe';

  @override
  String favoritesLiveEditionOnlyHint(String year) {
    return 'Sie sehen die Ergebnisse von $year. Kehren Sie zur laufenden Ausgabe zurück, um Ihren Lieblingsteams zu folgen.';
  }

  @override
  String get showLiveEdition => 'Zurück zur laufenden Ausgabe';

  @override
  String get signIn => 'Anmelden';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get settingsTheme => 'Design';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get settingsAccount => 'Konto';

  @override
  String accountSignedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get accountSignedOutHint =>
      'Melden Sie sich an, um Ihre Lieblingsteams zu behalten. Alles andere funktioniert ohne Konto.';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutEverywhere => 'Von allen Geräten abmelden';

  @override
  String get settingsAbout => 'Über';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get settingsAdministration => 'Verwaltung';

  @override
  String get liveEditionTitle => 'Live-Ausgabe';

  @override
  String get liveEditionHint => 'Renntag und RaceResult-Adressen';

  @override
  String get liveEditionRaceresultNumber => 'RaceResult-Nummer oder Adresse';

  @override
  String get liveEditionRaceresultNumberHint =>
      'Beispiel: 409130, die Zahl in der Adresse my.raceresult.com/409130';

  @override
  String get liveEditionFillUrls => 'Aus RaceResult ausfüllen';

  @override
  String liveEditionUrlsFilled(String eventName) {
    return 'Datum und Adressen für „$eventName“ gefunden. Prüfen und dann speichern.';
  }

  @override
  String liveEditionUrlsFilledWithoutDate(String eventName) {
    return 'Adressen für „$eventName“ gefunden, aber kein Datum: Tag des Starts auswählen.';
  }

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get liveEditionListsNotFound =>
      'Listen nicht gefunden. Nummer prüfen oder die Adressen selbst einfügen.';

  @override
  String get liveEditionRaceDate => 'Tag des Starts';

  @override
  String get liveEditionEventName => 'Name der Veranstaltung';

  @override
  String get liveEditionEventId => 'Kennung der Favoriten';

  @override
  String get liveEditionEventIdHint =>
      'Jedes Jahr anders, zum Beispiel 24h-rollers-2027. Es ist nicht die RaceResult-Nummer.';

  @override
  String get liveEditionRankingUrl => 'Adresse der Rangliste';

  @override
  String get liveEditionLapsUrl => 'Adresse der Runden (optional)';

  @override
  String get liveEditionRequired => 'Pflichtfeld';

  @override
  String get liveEditionInvalidId =>
      'Nur Buchstaben ohne Akzente, Ziffern und Bindestriche';

  @override
  String get liveEditionInvalidUrl =>
      'Eine https://-Adresse von raceresult.com wird erwartet';

  @override
  String get liveEditionSave => 'Speichern';

  @override
  String get liveEditionSaved => 'Einstellungen gespeichert';

  @override
  String get liveEditionSaveError =>
      'Speichern nicht möglich. Nichts wurde geändert, bitte erneut versuchen.';

  @override
  String liveEditionYearChangeTitle(String year) {
    return 'Zur Ausgabe $year wechseln?';
  }

  @override
  String liveEditionYearChangeBody(String previousYear) {
    return 'Alle Nutzer sehen dann diese Ausgabe. Die Ausgabe $previousYear bleibt im Verlauf verfügbar.';
  }

  @override
  String liveEditionYearChangeUnchanged(String previousYear, String fields) {
    return 'Achtung, diese Felder stammen noch von $previousYear: $fields.';
  }

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String timingAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RaceResult antwortet: $count Teams',
      one: 'RaceResult antwortet: 1 Team',
    );
    return '$_temp0';
  }

  @override
  String timingLapsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rangliste gelesen: $count Teams. Runden noch nicht gelesen.',
      one: 'Rangliste gelesen: 1 Team. Runden noch nicht gelesen.',
    );
    return '$_temp0 In einer Minute aktualisieren.';
  }

  @override
  String get timingUnavailable =>
      'Die Rangliste ist auf RaceResult nicht lesbar. Adresse prüfen.';

  @override
  String get timingOver =>
      'Rennen beendet: Die Ergebnisse kommen aus dem Verlauf, RaceResult wird nicht mehr abgefragt.';

  @override
  String get administratorsOnly => 'Nur für Administratoren';

  @override
  String get administratorsOnlyHint =>
      'Melden Sie sich mit einem Administratorkonto an.';

  @override
  String loginWelcome(String appName) {
    return 'Willkommen bei $appName';
  }

  @override
  String get loginIntro =>
      'Geben Sie Ihre E-Mail-Adresse ein, um sich anzumelden oder ein Konto zu erstellen. Ihr Konto dient nur dazu, Ihre Lieblingsteams zu speichern.';

  @override
  String get emailLabel => 'E-Mail';

  @override
  String get emailHint => 'Geben Sie Ihre E-Mail-Adresse ein';

  @override
  String get loginSubmit => 'Anmelden / Registrieren';

  @override
  String get loginFailed =>
      'Anmeldung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get loginHowTitle => 'Wie funktioniert die Anmeldung?';

  @override
  String get loginHowBody =>
      'Anmelden und Registrieren sind dasselbe.\n\nGeben Sie Ihre E-Mail-Adresse ein: Besteht bereits ein Konto, erhalten Sie Ihre Favoriten zurück, andernfalls wird ein Konto für Sie erstellt.';

  @override
  String get loginNoPasswordTitle => 'Warum gibt es kein Passwort?';

  @override
  String get loginNoPasswordBody =>
      'Ein Einmalcode wird an Ihre E-Mail-Adresse gesendet, den Sie eingeben, um Ihre Identität zu bestätigen.\n\nDas ist einfacher und sicherer als ein Passwort, das schwach, wiederverwendet, gestohlen oder vergessen sein kann.';

  @override
  String get codeIntro =>
      'Geben Sie den Bestätigungscode ein, der an Ihre E-Mail-Adresse gesendet wurde.';

  @override
  String get codeLabel => 'Bestätigungscode';

  @override
  String get codeSubmit => 'Bestätigen';

  @override
  String get codeInvalid => 'Falscher Bestätigungscode.';

  @override
  String get close => 'Schließen';

  @override
  String get back => 'Zurück';
}
