import 'package:le_mans_roller_live_app/config/app_config.dart';

class AppTranslations {
  static const Map<String, Map<String, String>> t = {
    'fr': {
      'search_hint': 'Chercher une équipe ou un dossard...',
      'refreshing': 'Mise à jour des chronos...',
      'no_results': 'Aucun résultat trouvé.',
      'sort_rank': 'Rang Général',
      'sort_bib': 'Dossard',
      'sort_dist': 'Distance',
      'sort_speed': 'Vitesse Moy.',
      'filter_all': 'Toutes',
      'tooltip_rank': 'Rang au classement général',
      'tooltip_bib': 'Numéro de dossard',
      'tooltip_team': 'Nom de l\'équipe',
      'tooltip_cat_laps_dist':
          'Catégorie • Nombre de tours • Distance parcourue',
      'tooltip_last_lap': 'Temps du dernier tour',
      'tooltip_current_lap': 'Chronomètre du tour en cours',
      'tooltip_delta': 'Écart de temps avec le tour précédent',
      'finished': 'TERMINÉ',
      'laps_abbr': 'T',
      // --- AJOUTS POUR LA PAGE DETAILS ---
      'laps_history': 'Historique des tours',
      'col_lap': 'Tour',
      'col_time_of_day': 'Heure Pass.',
      'col_lap_time': 'Temps Tour',
      'col_delta': 'Écart',
    },
    'en': {
      'search_hint': 'Search team or bib number...',
      'refreshing': 'Updating timing...',
      'no_results': 'No results found.',
      'sort_rank': 'General Rank',
      'sort_bib': 'Bib Number',
      'sort_dist': 'Distance',
      'sort_speed': 'Avg. Speed',
      'filter_all': 'All',
      'tooltip_rank': 'General classification rank',
      'tooltip_bib': 'Bib number',
      'tooltip_team': 'Team name',
      'tooltip_cat_laps_dist': 'Category • Number of laps • Distance covered',
      'tooltip_last_lap': 'Last lap time',
      'tooltip_current_lap': 'Current live lap time',
      'tooltip_delta': 'Time gap to the previous lap',
      'finished': 'FINISHED',
      'laps_abbr': 'L',
      // --- AJOUTS POUR LA PAGE DETAILS ---
      'laps_history': 'Laps history',
      'col_lap': 'Lap',
      'col_time_of_day': 'Time of Day',
      'col_lap_time': 'Lap Time',
      'col_delta': 'Gap',
    },
  };

  static String get(String key) {
    final appLocale = AppConfig.localization;
    final parsedAppLocale = appLocale.contains("_")
        ? appLocale.trim().split("_")[0].trim()
        : appLocale.trim();
    return t[parsedAppLocale]?[key] ?? key;
  }
}
