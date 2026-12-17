import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/ranking/ranking_filters.dart';
import 'package:le_mans_rollers_live_app/l10n/app_localizations.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Menu choosing the order in which the teams of the ranking are displayed.
class RankingSortButton extends ConsumerWidget {
  const RankingSortButton({super.key});

  String _labelOf(RankingSort sort, AppLocalizations l10n) {
    switch (sort) {
      case RankingSort.rank:
        return l10n.sortRank;
      case RankingSort.dossard:
        return l10n.sortBib;
      case RankingSort.bestLap:
        return l10n.sortBestLap;
      case RankingSort.lastLap:
        return l10n.sortLastLap;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedSort = ref.watch(
      rankingFiltersProvider.select((filters) => filters.sort),
    );

    return PopupMenuButton<RankingSort>(
      icon: const Icon(Icons.sort_rounded),
      tooltip: context.l10n.sortTitle,
      initialValue: selectedSort,
      onSelected: ref.read(rankingFiltersProvider.notifier).setSort,
      itemBuilder: (context) => [
        for (final sort in RankingSort.values)
          CheckedPopupMenuItem(
            value: sort,
            checked: sort == selectedSort,
            child: Text(_labelOf(sort, context.l10n)),
          ),
      ],
    );
  }
}
