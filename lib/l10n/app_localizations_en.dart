// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navRanking => 'Ranking';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navSettings => 'Settings';

  @override
  String get searchHint => 'Search a team or a bib number';

  @override
  String get searchClear => 'Clear the search';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get filterCategory => 'Category';

  @override
  String get filterNationality => 'Country';

  @override
  String get filterAll => 'All';

  @override
  String get filterFavoritesOnly => 'Favorites only';

  @override
  String get filtersReset => 'Reset';

  @override
  String get sortTitle => 'Sort by';

  @override
  String get sortRank => 'Rank';

  @override
  String get sortBib => 'Bib number';

  @override
  String get sortBestLap => 'Best lap';

  @override
  String get sortLastLap => 'Last lap';

  @override
  String get noTeamFound => 'No team found';

  @override
  String get noTeamFoundHint => 'Try another search or reset the filters.';

  @override
  String teamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count teams',
      one: '1 team',
      zero: 'No team',
    );
    return '$_temp0';
  }

  @override
  String get raceLive => 'LIVE';

  @override
  String get raceFinished => 'Finished';

  @override
  String get raceNotStarted => 'Not started';

  @override
  String get raceElapsed => 'Race time';

  @override
  String get raceRemaining => 'Remaining';

  @override
  String get raceStartsIn => 'Starts in';

  @override
  String get editionSelectorTooltip => 'Choose the year';

  @override
  String get editionLive => 'Live';

  @override
  String lastUpdate(String time) {
    return 'Updated at $time';
  }

  @override
  String connectionLost(String time) {
    return 'Connection lost. Data from $time.';
  }

  @override
  String timingStale(String time) {
    return 'The timing system has not sent any update since $time.';
  }

  @override
  String get retry => 'Retry';

  @override
  String get loadingError => 'Unable to load the data';

  @override
  String get loadingErrorHint => 'Check your connection and try again.';

  @override
  String get generalRank => 'Overall rank';

  @override
  String get categoryRank => 'Category rank';

  @override
  String get bib => 'Bib';

  @override
  String get laps => 'Laps';

  @override
  String lapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laps',
      one: '1 lap',
      zero: 'No lap',
    );
    return '$_temp0';
  }

  @override
  String get distance => 'Distance';

  @override
  String get averageSpeed => 'Average speed';

  @override
  String get totalTime => 'Race time';

  @override
  String get lastLap => 'Last lap';

  @override
  String get bestLap => 'Best lap';

  @override
  String get averageLap => 'Average lap';

  @override
  String get currentLap => 'Current lap';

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
  String get teamNotFound => 'Team not found';

  @override
  String teamNotFoundHint(String bib) {
    return 'No team wears the bib $bib.';
  }

  @override
  String get lapHistory => 'Lap history';

  @override
  String get lapChartTitle => 'Lap times';

  @override
  String lapNumber(int number) {
    return 'Lap $number';
  }

  @override
  String get lapColumn => 'Lap';

  @override
  String get passageColumn => 'Passage';

  @override
  String get lapTimeColumn => 'Lap time';

  @override
  String get deltaColumn => 'Delta';

  @override
  String get noLapYet => 'No lap completed yet';

  @override
  String get coachMode => 'Coach mode';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get leader => 'Leader';

  @override
  String get teamAhead => 'Team ahead';

  @override
  String get teamBehind => 'Team behind';

  @override
  String gapLaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count laps',
      one: '1 lap',
    );
    return '$_temp0';
  }

  @override
  String get gapTimeTooltip =>
      'Time between the last passages of the two teams on the line';

  @override
  String get gapLapsTooltip => 'Number of laps between the two teams';

  @override
  String get gapTied => 'Tied';

  @override
  String get nextPassage => 'Next passage';

  @override
  String nextPassageIn(String duration) {
    return 'expected in $duration';
  }

  @override
  String nextPassageLate(String duration) {
    return 'late by $duration';
  }

  @override
  String get lastLaps => 'Last laps';

  @override
  String get screenStaysOn => 'The screen stays on in coach mode.';

  @override
  String get favoritesEmptyTitle => 'No favorite yet';

  @override
  String get favoritesEmptyHint => 'Tap the star of a team to follow it here.';

  @override
  String get favoritesSignInHint =>
      'Sign in to keep your favorites after leaving the app.';

  @override
  String get favoriteSaveError =>
      'Unable to save the favorite. Please try again.';

  @override
  String get favoritesLiveEditionOnlyTitle =>
      'Favorites follow the live edition';

  @override
  String favoritesLiveEditionOnlyHint(String year) {
    return 'You are viewing the results of $year. Go back to the live edition to follow your favorite teams.';
  }

  @override
  String get showLiveEdition => 'Back to the live edition';

  @override
  String get signIn => 'Sign in';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System language';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsAccount => 'Account';

  @override
  String accountSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get accountSignedOutHint =>
      'Sign in to keep your favorite teams. Everything else works without an account.';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutEverywhere => 'Sign out of all devices';

  @override
  String get settingsAbout => 'About';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get settingsAdministration => 'Administration';

  @override
  String get liveEditionTitle => 'Live edition';

  @override
  String get liveEditionHint => 'Race day and RaceResult addresses';

  @override
  String get liveEditionRaceresultNumber => 'RaceResult number or address';

  @override
  String get liveEditionRaceresultNumberHint =>
      'Example: 409130, the number in the address my.raceresult.com/409130';

  @override
  String get liveEditionFillUrls => 'Fill in from RaceResult';

  @override
  String liveEditionUrlsFilled(String eventName) {
    return 'Date and addresses found for \"$eventName\". Check them, then save.';
  }

  @override
  String liveEditionUrlsFilledWithoutDate(String eventName) {
    return 'Addresses found for \"$eventName\", but not the date: choose the day of the start.';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get liveEditionListsNotFound =>
      'Lists not found. Check the number, or paste the addresses yourself.';

  @override
  String get liveEditionRaceDate => 'Day of the start';

  @override
  String get liveEditionEventName => 'Name of the event';

  @override
  String get liveEditionEventId => 'Identifier of the favorites';

  @override
  String get liveEditionEventIdHint =>
      'Different each year, for example 24h-rollers-2027. It is not the RaceResult number.';

  @override
  String get liveEditionRankingUrl => 'Address of the ranking';

  @override
  String get liveEditionLapsUrl => 'Address of the laps (optional)';

  @override
  String get liveEditionRequired => 'Required field';

  @override
  String get liveEditionInvalidId =>
      'Letters without accents, digits and dashes only';

  @override
  String get liveEditionInvalidUrl =>
      'An https:// address of raceresult.com is expected';

  @override
  String get liveEditionSave => 'Save';

  @override
  String get liveEditionSaved => 'Settings saved';

  @override
  String get liveEditionSaveError =>
      'Unable to save. Nothing was changed, please try again.';

  @override
  String liveEditionYearChangeTitle(String year) {
    return 'Switch to the $year edition?';
  }

  @override
  String liveEditionYearChangeBody(String previousYear) {
    return 'Every user will see this edition. The $previousYear edition will stay available in the history.';
  }

  @override
  String liveEditionYearChangeUnchanged(String previousYear, String fields) {
    return 'Warning, these fields are still the ones of $previousYear: $fields.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String timingAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RaceResult responds: $count teams',
      one: 'RaceResult responds: 1 team',
    );
    return '$_temp0';
  }

  @override
  String timingLapsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ranking received: $count teams. Laps not received yet.',
      one: 'Ranking received: 1 team. Laps not received yet.',
    );
    return '$_temp0 Refresh in a minute.';
  }

  @override
  String get timingUnavailable =>
      'The ranking cannot be read on RaceResult. Check its address.';

  @override
  String get timingOver =>
      'The race is over: the results come from the history, RaceResult is not read anymore.';

  @override
  String get administratorsOnly => 'Administrators only';

  @override
  String get administratorsOnlyHint => 'Sign in with an administrator account.';

  @override
  String loginWelcome(String appName) {
    return 'Welcome to $appName';
  }

  @override
  String get loginIntro =>
      'Enter your email address to sign in or create an account. Your account is only used to keep your favorite teams.';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'Enter your email address';

  @override
  String get loginSubmit => 'Sign in / Sign up';

  @override
  String get loginFailed => 'Sign-in failed. Please try again.';

  @override
  String get loginHowTitle => 'How does sign-in work?';

  @override
  String get loginHowBody =>
      'Signing in and signing up are the same thing.\n\nEnter your email address: if an account already exists you get your favorites back, otherwise an account is created for you.';

  @override
  String get loginNoPasswordTitle => 'Why is there no password?';

  @override
  String get loginNoPasswordBody =>
      'A single-use code is sent to your email address and you enter it to prove your identity.\n\nIt is simpler and safer than a password that can be weak, reused, stolen or forgotten.';

  @override
  String get codeIntro =>
      'Enter the verification code sent to your email address.';

  @override
  String get codeLabel => 'Verification code';

  @override
  String get codeSubmit => 'Verify';

  @override
  String get codeInvalid => 'Incorrect verification code.';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';
}
