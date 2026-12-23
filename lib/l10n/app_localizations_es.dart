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
  String get settingsAdministration => 'Administración';

  @override
  String get liveEditionTitle => 'Edición en directo';

  @override
  String get liveEditionHint => 'Día de la carrera y direcciones de RaceResult';

  @override
  String get liveEditionRaceresultNumber => 'Número o dirección RaceResult';

  @override
  String get liveEditionRaceresultNumberHint =>
      'Ejemplo: 409130, el número de la dirección my.raceresult.com/409130';

  @override
  String get liveEditionFillUrls => 'Rellenar desde RaceResult';

  @override
  String liveEditionUrlsFilled(String eventName) {
    return 'Fecha y direcciones encontradas para «$eventName». Compruébelas y guarde.';
  }

  @override
  String liveEditionUrlsFilledWithoutDate(String eventName) {
    return 'Direcciones encontradas para «$eventName», pero no la fecha: elija el día de la salida.';
  }

  @override
  String get refresh => 'Actualizar';

  @override
  String get liveEditionListsNotFound =>
      'Listas no encontradas. Compruebe el número o pegue las direcciones.';

  @override
  String get liveEditionRaceDate => 'Día de la salida';

  @override
  String get liveEditionEventName => 'Nombre de la prueba';

  @override
  String get liveEditionEventId => 'Identificador de los favoritos';

  @override
  String get liveEditionEventIdHint =>
      'Diferente cada año, por ejemplo 24h-rollers-2027. No es el número de RaceResult.';

  @override
  String get liveEditionRankingUrl => 'Dirección de la clasificación';

  @override
  String get liveEditionLapsUrl => 'Dirección de las vueltas (opcional)';

  @override
  String get liveEditionRequired => 'Campo obligatorio';

  @override
  String get liveEditionInvalidId =>
      'Solo letras sin acentos, cifras y guiones';

  @override
  String get liveEditionInvalidUrl =>
      'Se espera una dirección https:// de raceresult.com';

  @override
  String get liveEditionSave => 'Guardar';

  @override
  String get liveEditionSaved => 'Ajustes guardados';

  @override
  String get liveEditionSaveError =>
      'No se pudo guardar. No se ha cambiado nada, inténtelo de nuevo.';

  @override
  String liveEditionYearChangeTitle(String year) {
    return '¿Pasar a la edición $year?';
  }

  @override
  String liveEditionYearChangeBody(String previousYear) {
    return 'Todos los usuarios verán esta edición. La edición $previousYear seguirá disponible en el historial.';
  }

  @override
  String liveEditionYearChangeUnchanged(String previousYear, String fields) {
    return 'Atención, estos campos siguen siendo los de $previousYear: $fields.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String timingAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'RaceResult responde: $count equipos',
      one: 'RaceResult responde: 1 equipo',
    );
    return '$_temp0';
  }

  @override
  String timingLapsUnavailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Clasificación leída: $count equipos. Vueltas aún no leídas.',
      one: 'Clasificación leída: 1 equipo. Vueltas aún no leídas.',
    );
    return '$_temp0 Actualice en un minuto.';
  }

  @override
  String get timingUnavailable =>
      'No se puede leer la clasificación en RaceResult. Compruebe su dirección.';

  @override
  String get timingOver =>
      'Carrera terminada: los resultados vienen del historial, ya no se consulta RaceResult.';

  @override
  String get administratorsOnly => 'Solo para administradores';

  @override
  String get administratorsOnlyHint =>
      'Inicie sesión con una cuenta de administrador.';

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
