import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/favorites/favorites_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Star adding a team to the favorites of the user, or removing it.
///
/// The favorites follow the teams of the live edition: the star is hidden in the results of a past edition,
/// where the same dossard was worn by another team.
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.dossard});

  final String dossard;

  Future<void> _toggle(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final errorMessage = context.l10n.favoriteSaveError;

    final isSaved = await ref
        .read(favoritesControllerProvider.notifier)
        .toggle(dossard);
    if (!isSaved) {
      messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLiveEditionDisplayed = ref.watch(
      selectedEditionProvider.select((pastEdition) => pastEdition == null),
    );
    if (!isLiveEditionDisplayed) {
      return const SizedBox.shrink();
    }

    /* Selecting this single dossard avoids rebuilding every star of a list when one favorite changes */
    final isFavorite = ref.watch(
      favoritesControllerProvider.select(
        (favorites) => favorites.contains(dossard),
      ),
    );

    return IconButton(
      onPressed: () => _toggle(context, ref),
      visualDensity: VisualDensity.compact,
      tooltip: isFavorite
          ? context.l10n.removeFavorite
          : context.l10n.addFavorite,
      icon: Icon(isFavorite ? Icons.star_rounded : Icons.star_outline_rounded),
      color: isFavorite
          ? context.liveColors.favorite
          : context.colors.onSurfaceVariant,
    );
  }
}
