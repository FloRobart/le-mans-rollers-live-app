// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navRanking => 'Clasificación';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get searchHint => 'Buscar un equipo o un dorsal';

  @override
  String get searchClear => 'Borrar la búsqueda';

  @override
  String get filtersTitle => 'Filtros';

  @override
  String get filterCategory => 'Categoría';

  @override
  String get filterNationality => 'País';

  @override
  String get filterAll => 'Todas';

  @override
  String get filterFavoritesOnly => 'Solo favoritos';

  @override
  String get filtersReset => 'Restablecer';

  @override
  String get sortTitle => 'Ordenar por';

  @override
  String get sortRank => 'Puesto';

  @override
  String get sortBib => 'Dorsal';

  @override
  String get sortBestLap => 'Mejor vuelta';

  @override
  String get sortLastLap => 'Última vuelta';

  @override
  String get noTeamFound => 'Ningún equipo encontrado';

  @override
  String get noTeamFoundHint =>
      'Pruebe otra búsqueda o restablezca los filtros.';

  @override
  String teamsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count equipos',
      one: '1 equipo',
      zero: 'Ningún equipo',
    );
    return '$_temp0';
  }

  @override
  String get raceLive => 'EN DIRECTO';

  @override
  String get raceFinished => 'Terminada';

  @override
  String get raceNotStarted => 'No iniciada';

  @override
  String get raceElapsed => 'Tiempo de carrera';

  @override
  String get raceRemaining => 'Tiempo restante';

  @override
  String get raceStartsIn => 'Salida en';

  @override
  String get editionSelectorTooltip => 'Elegir el año';

  @override
  String get editionLive => 'En directo';

  @override
  String lastUpdate(String time) {
    return 'Actualizado a las $time';
  }

  @override
  String connectionLost(String time) {
    return 'Conexión perdida. Datos de las $time.';
  }

  @override
  String timingStale(String time) {
    return 'El cronometraje no ha enviado ninguna actualización desde las $time.';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get loadingError => 'No se pueden cargar los datos';

  @override
  String get loadingErrorHint => 'Compruebe su conexión e inténtelo de nuevo.';

  @override
  String get generalRank => 'Puesto general';

  @override
  String get categoryRank => 'Puesto en la categoría';

  @override
  String get bib => 'Dorsal';

  @override
  String get laps => 'Vueltas';

  @override
  String lapsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vueltas',
      one: '1 vuelta',
      zero: 'Ninguna vuelta',
    );
    return '$_temp0';
  }

  @override
  String get distance => 'Distancia';

  @override
  String get averageSpeed => 'Velocidad media';

  @override
  String get totalTime => 'Tiempo de carrera';

  @override
  String get lastLap => 'Última vuelta';

  @override
  String get bestLap => 'Mejor vuelta';

  @override
  String get averageLap => 'Vuelta media';

  @override
  String get currentLap => 'Vuelta en curso';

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
  String get teamNotFound => 'Equipo no encontrado';

  @override
  String teamNotFoundHint(String bib) {
    return 'Ningún equipo lleva el dorsal $bib.';
  }

  @override
  String get lapHistory => 'Historial de vueltas';

  @override
  String get lapChartTitle => 'Tiempos por vuelta';

  @override
  String lapNumber(int number) {
    return 'Vuelta $number';
  }

  @override
  String get lapColumn => 'Vuelta';

  @override
  String get passageColumn => 'Paso';

  @override
  String get lapTimeColumn => 'Tiempo';

  @override
  String get deltaColumn => 'Diferencia';

  @override
  String get noLapYet => 'Ninguna vuelta completada por ahora';

  @override
  String get coachMode => 'Modo entrenador';

  @override
  String get addFavorite => 'Añadir a favoritos';

  @override
  String get removeFavorite => 'Quitar de favoritos';

  @override
  String get leader => 'En cabeza';

  @override
  String get teamAhead => 'Equipo delante';

  @override
  String get teamBehind => 'Equipo detrás';

  @override
  String gapLaps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vueltas',
      one: '1 vuelta',
    );
    return '$_temp0';
  }

  @override
  String get gapTimeTooltip =>
      'Tiempo entre los últimos pasos de los dos equipos por la línea';

  @override
  String get gapLapsTooltip =>
      'Número de vueltas de diferencia entre los dos equipos';

  @override
  String get gapTied => 'Empate';

  @override
  String get nextPassage => 'Próximo paso';

  @override
  String nextPassageIn(String duration) {
    return 'previsto en $duration';
  }

  @override
  String nextPassageLate(String duration) {
    return 'con $duration de retraso';
  }

  @override
  String get lastLaps => 'Últimas vueltas';

  @override
  String get screenStaysOn =>
      'La pantalla permanece encendida en modo entrenador.';

  @override
  String get favoritesEmptyTitle => 'Aún no hay favoritos';

  @override
  String get favoritesEmptyHint =>
      'Toque la estrella de un equipo para seguirlo aquí.';

  @override
  String get favoritesSignInHint =>
      'Inicie sesión para conservar sus favoritos después de salir de la aplicación.';

  @override
  String get favoriteSaveError =>
      'No se puede guardar el favorito. Inténtelo de nuevo.';

  @override
  String get favoritesLiveEditionOnlyTitle =>
      'Los favoritos siguen la edición en directo';

  @override
  String favoritesLiveEditionOnlyHint(String year) {
    return 'Está consultando los resultados de $year. Vuelva a la edición en directo para seguir a sus equipos favoritos.';
  }

  @override
  String get showLiveEdition => 'Volver al directo';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String accountSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get accountSignedOutHint =>
      'Inicie sesión para conservar sus equipos favoritos. Todo lo demás funciona sin cuenta.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutEverywhere => 'Cerrar sesión en todos los dispositivos';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String version(String version) {
    return 'Versión $version';
  }

  @override
  String loginWelcome(String appName) {
    return 'Bienvenido a $appName';
  }

  @override
  String get loginIntro =>
      'Introduzca su correo electrónico para iniciar sesión o crear una cuenta. Su cuenta solo sirve para conservar sus equipos favoritos.';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get emailHint => 'Introduzca su correo electrónico';

  @override
  String get loginSubmit => 'Iniciar sesión / Registrarse';

  @override
  String get loginFailed => 'Error al iniciar sesión. Inténtelo de nuevo.';

  @override
  String get loginHowTitle => '¿Cómo funciona el inicio de sesión?';

  @override
  String get loginHowBody =>
      'Iniciar sesión y registrarse es lo mismo.\n\nIntroduzca su correo electrónico: si ya existe una cuenta recupera sus favoritos, si no, se crea una cuenta para usted.';

  @override
  String get loginNoPasswordTitle => '¿Por qué no hay contraseña?';

  @override
  String get loginNoPasswordBody =>
      'Se envía un código de un solo uso a su correo electrónico y usted lo introduce para demostrar su identidad.\n\nEs más sencillo y más seguro que una contraseña que puede ser débil, reutilizada, robada u olvidada.';

  @override
  String get codeIntro =>
      'Introduzca el código de verificación enviado a su correo electrónico.';

  @override
  String get codeLabel => 'Código de verificación';

  @override
  String get codeSubmit => 'Verificar';

  @override
  String get codeInvalid => 'Código de verificación incorrecto.';

  @override
  String get close => 'Cerrar';

  @override
  String get back => 'Atrás';
}
