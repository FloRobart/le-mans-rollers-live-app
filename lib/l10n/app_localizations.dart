import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
  ];

  /// No description provided for @navRanking.
  ///
  /// In en, this message translates to:
  /// **'Ranking'**
  String get navRanking;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search a team or a bib number'**
  String get searchHint;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear the search'**
  String get searchClear;

  /// No description provided for @filtersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersTitle;

  /// No description provided for @filterCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get filterCategory;

  /// No description provided for @filterNationality.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get filterNationality;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterFavoritesOnly.
  ///
  /// In en, this message translates to:
  /// **'Favorites only'**
  String get filterFavoritesOnly;

  /// No description provided for @filtersReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filtersReset;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortTitle;

  /// No description provided for @sortRank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get sortRank;

  /// No description provided for @sortBib.
  ///
  /// In en, this message translates to:
  /// **'Bib number'**
  String get sortBib;

  /// No description provided for @sortBestLap.
  ///
  /// In en, this message translates to:
  /// **'Best lap'**
  String get sortBestLap;

  /// No description provided for @sortLastLap.
  ///
  /// In en, this message translates to:
  /// **'Last lap'**
  String get sortLastLap;

  /// No description provided for @noTeamFound.
  ///
  /// In en, this message translates to:
  /// **'No team found'**
  String get noTeamFound;

  /// No description provided for @noTeamFoundHint.
  ///
  /// In en, this message translates to:
  /// **'Try another search or reset the filters.'**
  String get noTeamFoundHint;

  /// No description provided for @teamsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No team} =1{1 team} other{{count} teams}}'**
  String teamsCount(int count);

  /// No description provided for @raceLive.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get raceLive;

  /// No description provided for @raceFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get raceFinished;

  /// No description provided for @raceNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get raceNotStarted;

  /// No description provided for @raceElapsed.
  ///
  /// In en, this message translates to:
  /// **'Race time'**
  String get raceElapsed;

  /// No description provided for @raceRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get raceRemaining;

  /// No description provided for @raceStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Starts in'**
  String get raceStartsIn;

  /// No description provided for @editionSelectorTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose the year'**
  String get editionSelectorTooltip;

  /// No description provided for @editionLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get editionLive;

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Updated at {time}'**
  String lastUpdate(String time);

  /// No description provided for @connectionLost.
  ///
  /// In en, this message translates to:
  /// **'Connection lost. Data from {time}.'**
  String connectionLost(String time);

  /// No description provided for @timingStale.
  ///
  /// In en, this message translates to:
  /// **'The timing system has not sent any update since {time}.'**
  String timingStale(String time);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loadingError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the data'**
  String get loadingError;

  /// No description provided for @loadingErrorHint.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get loadingErrorHint;

  /// No description provided for @generalRank.
  ///
  /// In en, this message translates to:
  /// **'Overall rank'**
  String get generalRank;

  /// No description provided for @categoryRank.
  ///
  /// In en, this message translates to:
  /// **'Category rank'**
  String get categoryRank;

  /// No description provided for @bib.
  ///
  /// In en, this message translates to:
  /// **'Bib'**
  String get bib;

  /// No description provided for @laps.
  ///
  /// In en, this message translates to:
  /// **'Laps'**
  String get laps;

  /// No description provided for @lapsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No lap} =1{1 lap} other{{count} laps}}'**
  String lapsCount(int count);

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @averageSpeed.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get averageSpeed;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Race time'**
  String get totalTime;

  /// No description provided for @lastLap.
  ///
  /// In en, this message translates to:
  /// **'Last lap'**
  String get lastLap;

  /// No description provided for @bestLap.
  ///
  /// In en, this message translates to:
  /// **'Best lap'**
  String get bestLap;

  /// No description provided for @averageLap.
  ///
  /// In en, this message translates to:
  /// **'Average lap'**
  String get averageLap;

  /// No description provided for @currentLap.
  ///
  /// In en, this message translates to:
  /// **'Current lap'**
  String get currentLap;

  /// No description provided for @unitKilometers.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get unitKilometers;

  /// No description provided for @unitKilometersPerHour.
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get unitKilometersPerHour;

  /// No description provided for @unitHours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get unitHours;

  /// No description provided for @unitMinutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get unitMinutes;

  /// No description provided for @unitSeconds.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get unitSeconds;

  /// No description provided for @unitMilliseconds.
  ///
  /// In en, this message translates to:
  /// **'ms'**
  String get unitMilliseconds;

  /// No description provided for @teamNotFound.
  ///
  /// In en, this message translates to:
  /// **'Team not found'**
  String get teamNotFound;

  /// No description provided for @teamNotFoundHint.
  ///
  /// In en, this message translates to:
  /// **'No team wears the bib {bib}.'**
  String teamNotFoundHint(String bib);

  /// No description provided for @lapHistory.
  ///
  /// In en, this message translates to:
  /// **'Lap history'**
  String get lapHistory;

  /// No description provided for @lapChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Lap times'**
  String get lapChartTitle;

  /// No description provided for @lapNumber.
  ///
  /// In en, this message translates to:
  /// **'Lap {number}'**
  String lapNumber(int number);

  /// No description provided for @lapColumn.
  ///
  /// In en, this message translates to:
  /// **'Lap'**
  String get lapColumn;

  /// No description provided for @passageColumn.
  ///
  /// In en, this message translates to:
  /// **'Passage'**
  String get passageColumn;

  /// No description provided for @lapTimeColumn.
  ///
  /// In en, this message translates to:
  /// **'Lap time'**
  String get lapTimeColumn;

  /// No description provided for @deltaColumn.
  ///
  /// In en, this message translates to:
  /// **'Delta'**
  String get deltaColumn;

  /// No description provided for @noLapYet.
  ///
  /// In en, this message translates to:
  /// **'No lap completed yet'**
  String get noLapYet;

  /// No description provided for @coachMode.
  ///
  /// In en, this message translates to:
  /// **'Coach mode'**
  String get coachMode;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// No description provided for @leader.
  ///
  /// In en, this message translates to:
  /// **'Leader'**
  String get leader;

  /// No description provided for @teamAhead.
  ///
  /// In en, this message translates to:
  /// **'Team ahead'**
  String get teamAhead;

  /// No description provided for @teamBehind.
  ///
  /// In en, this message translates to:
  /// **'Team behind'**
  String get teamBehind;

  /// No description provided for @gapLaps.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 lap} other{{count} laps}}'**
  String gapLaps(int count);

  /// No description provided for @gapTimeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Time between the last passages of the two teams on the line'**
  String get gapTimeTooltip;

  /// No description provided for @gapLapsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Number of laps between the two teams'**
  String get gapLapsTooltip;

  /// No description provided for @gapTied.
  ///
  /// In en, this message translates to:
  /// **'Tied'**
  String get gapTied;

  /// No description provided for @nextPassage.
  ///
  /// In en, this message translates to:
  /// **'Next passage'**
  String get nextPassage;

  /// No description provided for @nextPassageIn.
  ///
  /// In en, this message translates to:
  /// **'expected in {duration}'**
  String nextPassageIn(String duration);

  /// No description provided for @nextPassageLate.
  ///
  /// In en, this message translates to:
  /// **'late by {duration}'**
  String nextPassageLate(String duration);

  /// No description provided for @lastLaps.
  ///
  /// In en, this message translates to:
  /// **'Last laps'**
  String get lastLaps;

  /// No description provided for @screenStaysOn.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on in coach mode.'**
  String get screenStaysOn;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorite yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the star of a team to follow it here.'**
  String get favoritesEmptyHint;

  /// No description provided for @favoritesSignInHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your favorites after leaving the app.'**
  String get favoritesSignInHint;

  /// No description provided for @favoriteSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the favorite. Please try again.'**
  String get favoriteSaveError;

  /// No description provided for @favoritesLiveEditionOnlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites follow the live edition'**
  String get favoritesLiveEditionOnlyTitle;

  /// No description provided for @favoritesLiveEditionOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'You are viewing the results of {year}. Go back to the live edition to follow your favorite teams.'**
  String favoritesLiveEditionOnlyHint(String year);

  /// No description provided for @showLiveEdition.
  ///
  /// In en, this message translates to:
  /// **'Back to the live edition'**
  String get showLiveEdition;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System language'**
  String get languageSystem;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @accountSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String accountSignedInAs(String email);

  /// No description provided for @accountSignedOutHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your favorite teams. Everything else works without an account.'**
  String get accountSignedOutHint;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all devices'**
  String get signOutEverywhere;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @settingsAdministration.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get settingsAdministration;

  /// No description provided for @liveEditionTitle.
  ///
  /// In en, this message translates to:
  /// **'Live edition'**
  String get liveEditionTitle;

  /// No description provided for @liveEditionHint.
  ///
  /// In en, this message translates to:
  /// **'Race day and RaceResult addresses'**
  String get liveEditionHint;

  /// No description provided for @liveEditionRaceresultNumber.
  ///
  /// In en, this message translates to:
  /// **'RaceResult number or address'**
  String get liveEditionRaceresultNumber;

  /// No description provided for @liveEditionRaceresultNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Example: 409130, the number in the address my.raceresult.com/409130'**
  String get liveEditionRaceresultNumberHint;

  /// No description provided for @liveEditionFillUrls.
  ///
  /// In en, this message translates to:
  /// **'Fill in from RaceResult'**
  String get liveEditionFillUrls;

  /// No description provided for @liveEditionUrlsFilled.
  ///
  /// In en, this message translates to:
  /// **'Date and addresses found for \"{eventName}\". Check them, then save.'**
  String liveEditionUrlsFilled(String eventName);

  /// No description provided for @liveEditionUrlsFilledWithoutDate.
  ///
  /// In en, this message translates to:
  /// **'Addresses found for \"{eventName}\", but not the date: choose the day of the start.'**
  String liveEditionUrlsFilledWithoutDate(String eventName);

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @liveEditionListsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Lists not found. Check the number, or paste the addresses yourself.'**
  String get liveEditionListsNotFound;

  /// No description provided for @liveEditionRaceDate.
  ///
  /// In en, this message translates to:
  /// **'Day of the start'**
  String get liveEditionRaceDate;

  /// No description provided for @liveEditionEventName.
  ///
  /// In en, this message translates to:
  /// **'Name of the event'**
  String get liveEditionEventName;

  /// No description provided for @liveEditionEventId.
  ///
  /// In en, this message translates to:
  /// **'Identifier of the favorites'**
  String get liveEditionEventId;

  /// No description provided for @liveEditionEventIdHint.
  ///
  /// In en, this message translates to:
  /// **'Different each year, for example 24h-rollers-2027. It is not the RaceResult number.'**
  String get liveEditionEventIdHint;

  /// No description provided for @liveEditionRankingUrl.
  ///
  /// In en, this message translates to:
  /// **'Address of the ranking'**
  String get liveEditionRankingUrl;

  /// No description provided for @liveEditionLapsUrl.
  ///
  /// In en, this message translates to:
  /// **'Address of the laps (optional)'**
  String get liveEditionLapsUrl;

  /// No description provided for @liveEditionRequired.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get liveEditionRequired;

  /// No description provided for @liveEditionInvalidId.
  ///
  /// In en, this message translates to:
  /// **'Letters without accents, digits and dashes only'**
  String get liveEditionInvalidId;

  /// No description provided for @liveEditionInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'An https:// address of raceresult.com is expected'**
  String get liveEditionInvalidUrl;

  /// No description provided for @liveEditionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get liveEditionSave;

  /// No description provided for @liveEditionSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get liveEditionSaved;

  /// No description provided for @liveEditionSaveError.
  ///
  /// In en, this message translates to:
  /// **'Unable to save. Nothing was changed, please try again.'**
  String get liveEditionSaveError;

  /// No description provided for @liveEditionYearChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch to the {year} edition?'**
  String liveEditionYearChangeTitle(String year);

  /// No description provided for @liveEditionYearChangeBody.
  ///
  /// In en, this message translates to:
  /// **'Every user will see this edition. The {previousYear} edition will stay available in the history.'**
  String liveEditionYearChangeBody(String previousYear);

  /// No description provided for @liveEditionYearChangeUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Warning, these fields are still the ones of {previousYear}: {fields}.'**
  String liveEditionYearChangeUnchanged(String previousYear, String fields);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @timingAvailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{RaceResult responds: 1 team} other{RaceResult responds: {count} teams}}'**
  String timingAvailable(int count);

  /// No description provided for @timingLapsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Ranking received: 1 team. Laps not received yet.} other{Ranking received: {count} teams. Laps not received yet.}} Refresh in a minute.'**
  String timingLapsUnavailable(int count);

  /// No description provided for @timingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The ranking cannot be read on RaceResult. Check its address.'**
  String get timingUnavailable;

  /// No description provided for @timingOver.
  ///
  /// In en, this message translates to:
  /// **'The race is over: the results come from the history, RaceResult is not read anymore.'**
  String get timingOver;

  /// No description provided for @administratorsOnly.
  ///
  /// In en, this message translates to:
  /// **'Administrators only'**
  String get administratorsOnly;

  /// No description provided for @administratorsOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in with an administrator account.'**
  String get administratorsOnlyHint;

  /// No description provided for @loginWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to {appName}'**
  String loginWelcome(String appName);

  /// No description provided for @loginIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address to sign in or create an account. Your account is only used to keep your favorite teams.'**
  String get loginIntro;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get emailHint;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in / Sign up'**
  String get loginSubmit;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get loginFailed;

  /// No description provided for @loginHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How does sign-in work?'**
  String get loginHowTitle;

  /// No description provided for @loginHowBody.
  ///
  /// In en, this message translates to:
  /// **'Signing in and signing up are the same thing.\n\nEnter your email address: if an account already exists you get your favorites back, otherwise an account is created for you.'**
  String get loginHowBody;

  /// No description provided for @loginNoPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Why is there no password?'**
  String get loginNoPasswordTitle;

  /// No description provided for @loginNoPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'A single-use code is sent to your email address and you enter it to prove your identity.\n\nIt is simpler and safer than a password that can be weak, reused, stolen or forgotten.'**
  String get loginNoPasswordBody;

  /// No description provided for @codeIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code sent to your email address.'**
  String get codeIntro;

  /// No description provided for @codeLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get codeLabel;

  /// No description provided for @codeSubmit.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get codeSubmit;

  /// No description provided for @codeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Incorrect verification code.'**
  String get codeInvalid;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
