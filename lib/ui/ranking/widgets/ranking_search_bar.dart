import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/widgets/ranking_filter_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Search field of the ranking, next to the button opening the filters.
class RankingSearchBar extends ConsumerStatefulWidget {
  const RankingSearchBar({super.key});

  @override
  ConsumerState<RankingSearchBar> createState() => _RankingSearchBarState();
}

class _RankingSearchBarState extends ConsumerState<RankingSearchBar> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(rankingFiltersProvider).query,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(rankingFiltersProvider.notifier).setQuery('');
  }

  void _openFilters() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const RankingFilterSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasQuery = ref.watch(
      rankingFiltersProvider.select((filters) => filters.query.isNotEmpty),
    );
    final activeFiltersCount = ref.watch(
      rankingFiltersProvider.select((filters) => filters.activeFiltersCount),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: ref.read(rankingFiltersProvider.notifier).setQuery,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: context.l10n.searchHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: hasQuery
                    ? IconButton(
                        onPressed: _clearSearch,
                        tooltip: context.l10n.searchClear,
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: _openFilters,
            tooltip: context.l10n.filtersTitle,
            icon: Badge(
              isLabelVisible: activeFiltersCount > 0,
              label: Text('$activeFiltersCount'),
              child: const Icon(Icons.tune_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
