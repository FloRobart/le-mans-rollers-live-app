// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navRanking => 'Classifica';

  @override
  String get navFavorites => 'Preferiti';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get searchHint => 'Cerca una squadra o un pettorale';

  @override
  String get searchClear => 'Cancella la ricerca';

  @override
  String get filtersTitle => 'Filtri';

  @override
  String get filterCategory => 'Categoria';

  @override
  String get filterNationality => 'Paese';

  @override
  String get filterAll => 'Tutte';

  @override
  String get filterFavoritesOnly => 'Solo preferiti';

  @override
  String get filtersReset => 'Reimposta';

  @override
  String get sortTitle => 'Ordina per';

  @override
  String get sortRank => 'Posizione';

  @override
  String get sortBib => 'Pettorale';

  @override
  String get sortBestLap => 'Giro migliore';

  @override
  String get sortLastLap => 'Ultimo giro';

  @override
  String get noTeamFound => 'Nessuna squadra trovata';

  @override
  String get noTeamFoundHint => 'Prova un\'altra ricerca o reimposta i filtri.';

  @override
  String teamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count squadre',
      one: '1 squadra',
      zero: 'Nessuna squadra',
    );
    return '$_temp0';
  }

  @override
  String get raceLive => 'IN DIRETTA';

  @override
  String get raceFinished => 'Terminata';

  @override
  String get raceNotStarted => 'Non iniziata';

  @override
  String get raceElapsed => 'Tempo di gara';

  @override
  String get raceRemaining => 'Tempo rimanente';

  @override
  String get raceStartsIn => 'Partenza tra';

  @override
  String get editionSelectorTooltip => 'Scegli l\'anno';

  @override
  String get editionLive => 'In diretta';

  @override
  String lastUpdate(String time) {
    return 'Aggiornato alle $time';
  }

  @override
  String connectionLost(String time) {
    return 'Connessione persa. Dati delle $time.';
  }

  @override
  String timingStale(String time) {
    return 'Il cronometraggio non ha inviato aggiornamenti dalle $time.';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get loadingError => 'Impossibile caricare i dati';

  @override
  String get loadingErrorHint => 'Controlla la connessione e riprova.';

  @override
  String get generalRank => 'Posizione generale';

  @override
  String get categoryRank => 'Posizione di categoria';

  @override
  String get bib => 'Pettorale';

  @override
  String get laps => 'Giri';

  @override
  String lapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giri',
      one: '1 giro',
      zero: 'Nessun giro',
    );
    return '$_temp0';
  }

  @override
  String get distance => 'Distanza';

  @override
  String get averageSpeed => 'Velocità media';

  @override
  String get totalTime => 'Tempo di gara';

  @override
  String get lastLap => 'Ultimo giro';

  @override
  String get bestLap => 'Giro migliore';

  @override
  String get averageLap => 'Giro medio';

  @override
  String get currentLap => 'Giro in corso';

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
  String get teamNotFound => 'Squadra non trovata';

  @override
  String teamNotFoundHint(String bib) {
    return 'Nessuna squadra indossa il pettorale $bib.';
  }

  @override
  String get lapHistory => 'Cronologia dei giri';

  @override
  String get lapChartTitle => 'Tempi sul giro';

  @override
  String lapNumber(int number) {
    return 'Giro $number';
  }

  @override
  String get lapColumn => 'Giro';

  @override
  String get passageColumn => 'Passaggio';

  @override
  String get lapTimeColumn => 'Tempo';

  @override
  String get deltaColumn => 'Distacco';

  @override
  String get noLapYet => 'Nessun giro completato per ora';

  @override
  String get coachMode => 'Modalità coach';

  @override
  String get addFavorite => 'Aggiungi ai preferiti';

  @override
  String get removeFavorite => 'Rimuovi dai preferiti';

  @override
  String get leader => 'In testa';

  @override
  String get teamAhead => 'Squadra davanti';

  @override
  String get teamBehind => 'Squadra dietro';

  @override
  String gapLaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giri',
      one: '1 giro',
    );
    return '$_temp0';
  }

  @override
  String get gapTimeTooltip =>
      'Tempo tra gli ultimi passaggi delle due squadre sulla linea';

  @override
  String get gapLapsTooltip => 'Numero di giri di distacco tra le due squadre';

  @override
  String get gapTied => 'Pari merito';

  @override
  String get nextPassage => 'Prossimo passaggio';

  @override
  String nextPassageIn(String duration) {
    return 'previsto tra $duration';
  }

  @override
  String nextPassageLate(String duration) {
    return 'in ritardo di $duration';
  }

  @override
  String get lastLaps => 'Ultimi giri';

  @override
  String get screenStaysOn => 'Lo schermo resta acceso in modalità coach.';

  @override
  String get favoritesEmptyTitle => 'Ancora nessun preferito';

  @override
  String get favoritesEmptyHint =>
      'Tocca la stella di una squadra per seguirla qui.';

  @override
  String get favoritesSignInHint =>
      'Accedi per conservare i tuoi preferiti dopo aver chiuso l\'applicazione.';

  @override
  String get favoriteSaveError => 'Impossibile salvare il preferito. Riprova.';

  @override
  String get favoritesLiveEditionOnlyTitle =>
      'I preferiti seguono l\'edizione in diretta';

  @override
  String favoritesLiveEditionOnlyHint(String year) {
    return 'Stai consultando i risultati del $year. Torna all\'edizione in diretta per seguire le tue squadre preferite.';
  }

  @override
  String get showLiveEdition => 'Torna alla diretta';

  @override
  String get signIn => 'Accedi';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get languageSystem => 'Lingua del sistema';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get settingsAccount => 'Account';

  @override
  String accountSignedInAs(String email) {
    return 'Accesso effettuato come $email';
  }

  @override
  String get accountSignedOutHint =>
      'Accedi per conservare le tue squadre preferite. Tutto il resto funziona senza account.';

  @override
  String get signOut => 'Esci';

  @override
  String get signOutEverywhere => 'Esci da tutti i dispositivi';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String version(String version) {
    return 'Versione $version';
  }

  @override
  String get settingsAdministration => 'Amministrazione';

  @override
  String get liveEditionTitle => 'Edizione in diretta';

  @override
  String get liveEditionHint => 'Giorno della gara e indirizzi RaceResult';

  @override
  String get liveEditionRaceresultNumber => 'Numero o indirizzo RaceResult';

  @override
  String get liveEditionRaceresultNumberHint =>
      'Esempio: 409130, il numero nell\'indirizzo my.raceresult.com/409130';

  @override
  String get liveEditionFillUrls => 'Compila da RaceResult';

  @override
  String liveEditionUrlsFilled(String eventName) {
    return 'Data e indirizzi trovati per «$eventName». Verificare, poi salvare.';
  }

  @override
  String liveEditionUrlsFilledWithoutDate(String eventName) {
    return 'Indirizzi trovati per «$eventName», ma non la data: scegliere il giorno della partenza.';
  }

  @override
  String get refresh => 'Aggiorna';

  @override
  String get liveEditionListsNotFound =>
      'Liste non trovate. Verificare il numero o incollare gli indirizzi.';

  @override
  String get liveEditionRaceDate => 'Giorno della partenza';

  @override
  String get liveEditionEventName => 'Nome dell\'evento';

  @override
  String get liveEditionEventId => 'Identificativo dei preferiti';

  @override
  String get liveEditionEventIdHint =>
      'Diverso ogni anno, per esempio 24h-rollers-2027. Non è il numero RaceResult.';

  @override
  String get liveEditionRankingUrl => 'Indirizzo della classifica';

  @override
  String get liveEditionLapsUrl => 'Indirizzo dei giri (facoltativo)';

  @override
  String get liveEditionRequired => 'Campo obbligatorio';

  @override
  String get liveEditionInvalidId =>
      'Solo lettere senza accenti, cifre e trattini';

  @override
  String get liveEditionInvalidUrl =>
      'È previsto un indirizzo https:// di raceresult.com';

  @override
  String get liveEditionSave => 'Salva';

  @override
  String get liveEditionSaved => 'Impostazioni salvate';

  @override
  String get liveEditionSaveError =>
      'Impossibile salvare. Nulla è stato modificato, riprovare.';

  @override
  String liveEditionYearChangeTitle(String year) {
    return 'Passare all\'edizione $year?';
  }

  @override
  String liveEditionYearChangeBody(String previousYear) {
    return 'Tutti gli utenti vedranno questa edizione. L\'edizione $previousYear resterà disponibile nella cronologia.';
  }

  @override
  String liveEditionYearChangeUnchanged(String previousYear, String fields) {
    return 'Attenzione, questi campi sono ancora quelli del $previousYear: $fields.';
  }

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'Conferma';

  @override
  String timingAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RaceResult risponde: $count squadre',
      one: 'RaceResult risponde: 1 squadra',
    );
    return '$_temp0';
  }

  @override
  String timingLapsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Classifica letta: $count squadre. Giri non ancora letti.',
      one: 'Classifica letta: 1 squadra. Giri non ancora letti.',
    );
    return '$_temp0 Aggiornare tra un minuto.';
  }

  @override
  String get timingUnavailable =>
      'La classifica non è leggibile su RaceResult. Verificarne l\'indirizzo.';

  @override
  String get timingOver =>
      'Gara terminata: i risultati provengono dalla cronologia, RaceResult non viene più interrogato.';

  @override
  String get administratorsOnly => 'Riservato agli amministratori';

  @override
  String get administratorsOnlyHint =>
      'Accedere con un account amministratore.';

  @override
  String loginWelcome(String appName) {
    return 'Benvenuto su $appName';
  }

  @override
  String get loginIntro =>
      'Inserisci il tuo indirizzo e-mail per accedere o creare un account. Il tuo account serve solo a conservare le tue squadre preferite.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'Inserisci il tuo indirizzo e-mail';

  @override
  String get loginSubmit => 'Accedi / Registrati';

  @override
  String get loginFailed => 'Accesso non riuscito. Riprova.';

  @override
  String get loginHowTitle => 'Come funziona l\'accesso?';

  @override
  String get loginHowBody =>
      'Accedere e registrarsi sono la stessa cosa.\n\nInserisci il tuo indirizzo e-mail: se esiste già un account ritrovi i tuoi preferiti, altrimenti viene creato un account per te.';

  @override
  String get loginNoPasswordTitle => 'Perché non c\'è una password?';

  @override
  String get loginNoPasswordBody =>
      'Un codice monouso viene inviato al tuo indirizzo e-mail e lo inserisci per dimostrare la tua identità.\n\nÈ più semplice e più sicuro di una password che può essere debole, riutilizzata, rubata o dimenticata.';

  @override
  String get codeIntro =>
      'Inserisci il codice di verifica inviato al tuo indirizzo e-mail.';

  @override
  String get codeLabel => 'Codice di verifica';

  @override
  String get codeSubmit => 'Verifica';

  @override
  String get codeInvalid => 'Codice di verifica errato.';

  @override
  String get close => 'Chiudi';

  @override
  String get back => 'Indietro';
}
