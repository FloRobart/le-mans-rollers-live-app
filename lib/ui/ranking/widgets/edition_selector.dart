import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Button choosing the year whose results are displayed: the live edition or a past one.
///
/// A single edition needs no selector: it is hidden until the history holds a past edition.
class EditionSelector extends ConsumerWidget {
  const EditionSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editions =
        ref.watch(
          editionsControllerProvider.select((resource) => resource.data),
        ) ??
        const <Edition>[];
    if (editions.length < 2) {
      return const SizedBox.shrink();
    }

    final displayedEdition =
        ref.watch(selectedEditionProvider) ?? _findLiveEdition(editions);

    return PopupMenuButton<Edition>(
      tooltip: context.l10n.editionSelectorTooltip,
      initialValue: displayedEdition,
      onSelected: (edition) =>
          ref.read(selectedEditionProvider.notifier).selectEdition(edition),
      itemBuilder: (context) => [
        for (final edition in editions)
          PopupMenuItem(
            value: edition,
            child: Text(_labelOf(context, edition)),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${displayedEdition.year}',
              style: context.textStyles.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const Icon(Icons.arrow_drop_down),
          ],
        ),
      ),
    );
  }

  /// The API always lists the live edition, the most recent one being taken in case it would not.
  Edition _findLiveEdition(List<Edition> editions) {
    return editions.firstWhere(
      (edition) => edition.isLive,
      orElse: () => editions.first,
    );
  }

  String _labelOf(BuildContext context, Edition edition) {
    if (!edition.isLive) {
      return '${edition.year}';
    }

    return '${edition.year} · ${context.l10n.editionLive}';
  }
}
