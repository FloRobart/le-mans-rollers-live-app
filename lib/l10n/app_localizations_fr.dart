// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navRanking => 'Classement';

  @override
  String get navFavorites => 'Favoris';

  @override
  String get navSettings => 'Réglages';

  @override
  String get searchHint => 'Chercher une équipe ou un dossard';

  @override
  String get searchClear => 'Effacer la recherche';

  @override
  String get filtersTitle => 'Filtres';

  @override
  String get filterCategory => 'Catégorie';

  @override
  String get filterNationality => 'Pays';

  @override
  String get filterAll => 'Toutes';

  @override
  String get filterFavoritesOnly => 'Favoris uniquement';

  @override
  String get filtersReset => 'Réinitialiser';

  @override
  String get sortTitle => 'Trier par';

  @override
  String get sortRank => 'Rang';

  @override
  String get sortBib => 'Dossard';

  @override
  String get sortBestLap => 'Meilleur tour';

  @override
  String get sortLastLap => 'Dernier tour';

  @override
  String get noTeamFound => 'Aucune équipe trouvée';

  @override
  String get noTeamFoundHint =>
      'Essayez une autre recherche ou réinitialisez les filtres.';

  @override
  String teamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count équipes',
      one: '1 équipe',
      zero: 'Aucune équipe',
    );
    return '$_temp0';
  }

  @override
  String get raceLive => 'EN DIRECT';

  @override
  String get raceFinished => 'Terminée';

  @override
  String get raceNotStarted => 'Pas commencée';

  @override
  String get raceElapsed => 'Temps de course';

  @override
  String get raceRemaining => 'Temps restant';

  @override
  String get raceStartsIn => 'Départ dans';

  @override
  String get editionSelectorTooltip => 'Choisir l\'année';

  @override
  String get editionLive => 'En direct';

  @override
  String lastUpdate(String time) {
    return 'Mis à jour à $time';
  }

  @override
  String connectionLost(String time) {
    return 'Connexion perdue. Données de $time.';
  }

  @override
  String timingStale(String time) {
    return 'Le chronométrage n\'a envoyé aucune mise à jour depuis $time.';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get loadingError => 'Impossible de charger les données';

  @override
  String get loadingErrorHint => 'Vérifiez votre connexion puis réessayez.';

  @override
  String get generalRank => 'Rang général';

  @override
  String get categoryRank => 'Rang catégorie';

  @override
  String get bib => 'Dossard';

  @override
  String get laps => 'Tours';

  @override
  String lapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tours',
      one: '1 tour',
      zero: 'Aucun tour',
    );
    return '$_temp0';
  }

  @override
  String get distance => 'Distance';

  @override
  String get averageSpeed => 'Vitesse moyenne';

  @override
  String get totalTime => 'Temps de course';

  @override
  String get lastLap => 'Dernier tour';

  @override
  String get bestLap => 'Meilleur tour';

  @override
  String get averageLap => 'Tour moyen';

  @override
  String get currentLap => 'Tour en cours';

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
  String get teamNotFound => 'Équipe introuvable';

  @override
  String teamNotFoundHint(String bib) {
    return 'Aucune équipe ne porte le dossard $bib.';
  }

  @override
  String get lapHistory => 'Historique des tours';

  @override
  String get lapChartTitle => 'Temps au tour';

  @override
  String lapNumber(int number) {
    return 'Tour $number';
  }

  @override
  String get lapColumn => 'Tour';

  @override
  String get passageColumn => 'Passage';

  @override
  String get lapTimeColumn => 'Temps';

  @override
  String get deltaColumn => 'Écart';

  @override
  String get noLapYet => 'Aucun tour bouclé pour l\'instant';

  @override
  String get coachMode => 'Mode coach';

  @override
  String get addFavorite => 'Ajouter aux favoris';

  @override
  String get removeFavorite => 'Retirer des favoris';

  @override
  String get leader => 'En tête';

  @override
  String get teamAhead => 'Équipe devant';

  @override
  String get teamBehind => 'Équipe derrière';

  @override
  String gapLaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tours',
      one: '1 tour',
    );
    return '$_temp0';
  }

  @override
  String get gapTimeTooltip =>
      'Temps entre les derniers passages des deux équipes sur la ligne';

  @override
  String get gapLapsTooltip =>
      'Nombre de tours d\'écart entre les deux équipes';

  @override
  String get gapTied => 'Ex æquo';

  @override
  String get nextPassage => 'Prochain passage';

  @override
  String nextPassageIn(String duration) {
    return 'prévu dans $duration';
  }

  @override
  String nextPassageLate(String duration) {
    return 'en retard de $duration';
  }

  @override
  String get lastLaps => 'Derniers tours';

  @override
  String get screenStaysOn => 'L\'écran reste allumé en mode coach.';

  @override
  String get favoritesEmptyTitle => 'Aucun favori pour l\'instant';

  @override
  String get favoritesEmptyHint =>
      'Touchez l\'étoile d\'une équipe pour la suivre ici.';

  @override
  String get favoritesSignInHint =>
      'Connectez-vous pour conserver vos favoris après avoir quitté l\'application.';

  @override
  String get favoriteSaveError =>
      'Impossible d\'enregistrer le favori. Veuillez réessayer.';

  @override
  String get favoritesLiveEditionOnlyTitle =>
      'Les favoris suivent l\'édition en direct';

  @override
  String favoritesLiveEditionOnlyHint(String year) {
    return 'Vous consultez les résultats de $year. Revenez à l\'édition en direct pour suivre vos équipes favorites.';
  }

  @override
  String get showLiveEdition => 'Revenir au direct';

  @override
  String get signIn => 'Se connecter';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get settingsAccount => 'Compte';

  @override
  String accountSignedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get accountSignedOutHint =>
      'Connectez-vous pour conserver vos équipes favorites. Tout le reste fonctionne sans compte.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get signOutEverywhere => 'Se déconnecter de tous les appareils';

  @override
  String get settingsAbout => 'À propos';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get settingsAdministration => 'Administration';

  @override
  String get liveEditionTitle => 'Édition en direct';

  @override
  String get liveEditionHint => 'Date de la course et adresses RaceResult';

  @override
  String get liveEditionRaceresultNumber => 'Numéro ou adresse RaceResult';

  @override
  String get liveEditionRaceresultNumberHint =>
      'Exemple : 409130, le nombre dans l\'adresse my.raceresult.com/409130';

  @override
  String get liveEditionFillUrls => 'Remplir depuis RaceResult';

  @override
  String liveEditionUrlsFilled(String eventName) {
    return 'Date et adresses trouvées pour « $eventName ». Vérifiez puis enregistrez.';
  }

  @override
  String liveEditionUrlsFilledWithoutDate(String eventName) {
    return 'Adresses trouvées pour « $eventName », mais pas la date : choisissez le jour du départ.';
  }

  @override
  String get refresh => 'Actualiser';

  @override
  String get liveEditionListsNotFound =>
      'Listes introuvables. Vérifiez le numéro, ou collez les adresses vous-même.';

  @override
  String get liveEditionRaceDate => 'Jour du départ';

  @override
  String get liveEditionEventName => 'Nom de l\'épreuve';

  @override
  String get liveEditionEventId => 'Identifiant des favoris';

  @override
  String get liveEditionEventIdHint =>
      'Différent chaque année, par exemple 24h-rollers-2027. Ce n\'est pas le numéro RaceResult.';

  @override
  String get liveEditionRankingUrl => 'Adresse du classement';

  @override
  String get liveEditionLapsUrl => 'Adresse des tours (facultatif)';

  @override
  String get liveEditionRequired => 'Champ obligatoire';

  @override
  String get liveEditionInvalidId =>
      'Lettres sans accent, chiffres, tirets uniquement';

  @override
  String get liveEditionInvalidUrl =>
      'Adresse https:// de raceresult.com attendue';

  @override
  String get liveEditionSave => 'Enregistrer';

  @override
  String get liveEditionSaved => 'Réglages enregistrés';

  @override
  String get liveEditionSaveError =>
      'Impossible d\'enregistrer. Rien n\'a été modifié, veuillez réessayer.';

  @override
  String liveEditionYearChangeTitle(String year) {
    return 'Passer à l\'édition $year ?';
  }

  @override
  String liveEditionYearChangeBody(String previousYear) {
    return 'Tous les utilisateurs verront cette édition. L\'édition $previousYear restera consultable dans l\'historique.';
  }

  @override
  String liveEditionYearChangeUnchanged(String previousYear, String fields) {
    return 'Attention, ces champs sont encore ceux de $previousYear : $fields.';
  }

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String timingAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RaceResult répond : $count équipes',
      one: 'RaceResult répond : 1 équipe',
    );
    return '$_temp0';
  }

  @override
  String timingLapsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Classement lu : $count équipes. Tours pas encore lus.',
      one: 'Classement lu : 1 équipe. Tours pas encore lus.',
    );
    return '$_temp0 Actualisez dans une minute.';
  }

  @override
  String get timingUnavailable =>
      'Classement illisible sur RaceResult. Vérifiez son adresse.';

  @override
  String get timingOver =>
      'Course terminée : les résultats viennent de l\'historique, RaceResult n\'est plus interrogé.';

  @override
  String get administratorsOnly => 'Réservé aux administrateurs';

  @override
  String get administratorsOnlyHint =>
      'Connectez-vous avec un compte administrateur.';

  @override
  String loginWelcome(String appName) {
    return 'Bienvenue sur $appName';
  }

  @override
  String get loginIntro =>
      'Entrez votre adresse e-mail pour vous connecter ou créer un compte. Votre compte sert uniquement à conserver vos équipes favorites.';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get emailHint => 'Entrez votre adresse e-mail';

  @override
  String get loginSubmit => 'Se connecter / S\'inscrire';

  @override
  String get loginFailed => 'Échec de la connexion. Veuillez réessayer.';

  @override
  String get loginHowTitle => 'Comment fonctionne la connexion ?';

  @override
  String get loginHowBody =>
      'Se connecter et s\'inscrire, c\'est la même chose.\n\nEntrez votre adresse e-mail : si un compte existe déjà vous retrouvez vos favoris, sinon un compte est créé pour vous.';

  @override
  String get loginNoPasswordTitle =>
      'Pourquoi n\'y a-t-il pas de mot de passe ?';

  @override
  String get loginNoPasswordBody =>
      'Un code à usage unique est envoyé à votre adresse e-mail, vous le saisissez pour prouver votre identité.\n\nC\'est plus simple et plus sûr qu\'un mot de passe qui peut être faible, réutilisé, volé ou oublié.';

  @override
  String get codeIntro =>
      'Entrez le code de vérification envoyé à votre adresse e-mail.';

  @override
  String get codeLabel => 'Code de vérification';

  @override
  String get codeSubmit => 'Vérifier';

  @override
  String get codeInvalid => 'Code de vérification incorrect.';

  @override
  String get close => 'Fermer';

  @override
  String get back => 'Retour';
}
