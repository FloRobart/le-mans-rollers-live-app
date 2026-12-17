import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/nationality_flag.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Panel letting the user narrow the ranking to a category, a country or the favorite teams.
///
/// Each change is applied at once: the ranking updates behind the panel.
class RankingFilterSheet extends ConsumerWidget {
  const RankingFilterSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(rankingFiltersProvider);
    final filtersController = ref.read(rankingFiltersProvider.notifier);
    final categories = ref.watch(availableCategoriesProvider);
    final nationalityCodes = ref.watch(availableNationalityCodesProvider);

    /* The favorites follow the teams of the live edition: they mean nothing in the results of a past one */
    final isLiveEditionDisplayed = ref.watch(
      selectedEditionProvider.select((pastEdition) => pastEdition == null),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          20 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.filtersTitle,
                    style: context.textStyles.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: filters.activeFiltersCount == 0
                      ? null
                      : filtersController.resetFilters,
                  child: Text(context.l10n.filtersReset),
                ),
              ],
            ),
            const SizedBox(height: 8),

            _FilterField(
              label: context.l10n.filterCategory,
              selectedValue: filters.category,
              onChanged: filtersController.setCategory,
              choices: [
                for (final category in categories)
                  DropdownMenuItem(
                    value: category,
                    child: Text(category, overflow: TextOverflow.ellipsis),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            _FilterField(
              label: context.l10n.filterNationality,
              selectedValue: filters.nationalityCode,
              onChanged: filtersController.setNationalityCode,
              choices: [
                for (final nationalityCode in nationalityCodes)
                  DropdownMenuItem(
                    value: nationalityCode,
                    child: Row(
                      children: [
                        NationalityFlag(nationalityCode: nationalityCode),
                        const SizedBox(width: 12),
                        Text(nationalityCode),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),

            if (isLiveEditionDisplayed) ...[
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.l10n.filterFavoritesOnly),
                value: filters.favoritesOnly,
                onChanged: filtersController.setFavoritesOnly,
              ),
              const SizedBox(height: 8),
            ],

            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l10n.close),
            ),
          ],
        ),
      ),
    );
  }
}

/// Drop-down list choosing the value of a filter, the first choice keeping every team.
class _FilterField extends StatelessWidget {
  const _FilterField({
    required this.label,
    required this.selectedValue,
    required this.choices,
    required this.onChanged,
  });

  final String label;

  /// Value the teams must have, null to keep every team.
  final String? selectedValue;
  final List<DropdownMenuItem<String?>> choices;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.textStyles.labelLarge?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),

        /* The key rebuilds the field when the filter is reset from outside of it */
        DropdownButtonFormField<String?>(
          key: ValueKey(selectedValue),
          initialValue: selectedValue,
          isExpanded: true,
          onChanged: onChanged,
          items: [
            DropdownMenuItem(value: null, child: Text(context.l10n.filterAll)),
            ...choices,
          ],
        ),
      ],
    );
  }
}
