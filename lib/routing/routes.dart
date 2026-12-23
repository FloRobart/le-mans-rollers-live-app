/// Central definition of the routes of the application.
class AppRoutes {
  AppRoutes._();

  /* Main tabs */
  static const String ranking = '/';
  static const String favorites = '/favorites';
  static const String settings = '/settings';

  /* Administration */
  static const String liveEdition = '/admin/live-edition';

  /* Teams */
  static const String dossardParameter = 'dossard';

  /// Path pattern of the detail of a team.
  static const String teamPath = '/teams/:$dossardParameter';

  /// Path of the coach mode, relative to the detail of the team.
  static const String coachPath = 'coach';

  static String team(String dossard) =>
      '/teams/${Uri.encodeComponent(dossard)}';

  static String coach(String dossard) => '${team(dossard)}/$coachPath';

  /* Auth */
  static const String login = '/login';

  /// Path of the verification code entry, relative to the login.
  static const String codeEntryPath = 'code';
  static const String codeEntry = '$login/$codeEntryPath';
}
