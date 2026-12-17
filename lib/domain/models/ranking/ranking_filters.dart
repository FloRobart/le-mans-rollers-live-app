import 'package:freezed_annotation/freezed_annotation.dart';

part 'ranking_filters.freezed.dart';

/// Order in which the teams of the ranking are displayed.
enum RankingSort { rank, dossard, bestLap, lastLap }

/// Criteria chosen by the user to narrow and order the ranking.
@freezed
abstract class RankingFilters with _$RankingFilters {
  const RankingFilters._();

  const factory RankingFilters({
    /// Text typed in the search field: a part of a team name or the beginning of a dossard.
    @Default('') String query,

    /// Category the teams must belong to, null to keep every category.
    String? category,

    /// Country code the teams must come from, null to keep every country.
    String? nationalityCode,
    @Default(false) bool favoritesOnly,
    @Default(RankingSort.rank) RankingSort sort,
  }) = _RankingFilters;

  /// Number of criteria hiding teams, the search and the sort order excluded.
  int get activeFiltersCount {
    return [
      category != null,
      nationalityCode != null,
      favoritesOnly,
    ].where((isActive) => isActive).length;
  }
}
