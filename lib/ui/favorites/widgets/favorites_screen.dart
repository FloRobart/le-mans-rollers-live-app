import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/data/services/auth/auth_manager.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/connection_banner.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/team_tile.dart';
import 'package:le_mans_rollers_live_app/ui/favorites/view_models/favorites_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen gathering the teams followed by the user, with the same live information as the ranking.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navFavorites)),
      body: CenteredContent(child: _buildBody(ref)),
    );
  }

  Widget _buildBody(WidgetRef ref) {
    final pastEdition = ref.watch(selectedEditionProvider);
    if (pastEdition != null) {
      return _LiveEditionOnlyView(pastYear: pastEdition.year);
    }

    final isSignedOut =
        ref.watch(authNotifierProvider) == AuthStatus.unauthenticated;

    return Column(
      children: [
        const ConnectionBanner(),
        if (isSignedOut) const _SignInHint(),
        const Expanded(child: _FavoriteTeams()),
      ],
    );
  }
}

/// Shown while the results of a past edition are displayed.
///
/// The favorites follow the teams of the live edition: from one edition to the next,
/// the same dossard is worn by another team.
class _LiveEditionOnlyView extends ConsumerWidget {
  const _LiveEditionOnlyView({required this.pastYear});

  final int pastYear;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MessageView(
      icon: Icons.history_rounded,
      title: context.l10n.favoritesLiveEditionOnlyTitle,
      hint: context.l10n.favoritesLiveEditionOnlyHint('$pastYear'),
      action: FilledButton(
        onPressed: () =>
            ref.read(selectedEditionProvider.notifier).selectLiveEdition(),
        child: Text(context.l10n.showLiveEdition),
      ),
    );
  }
}

class _FavoriteTeams extends ConsumerWidget {
  const _FavoriteTeams();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRankingLoading = ref.watch(
      rankingControllerProvider.select((ranking) => ranking.isLoading),
    );
    if (isRankingLoading) {
      return const LoadingView();
    }

    final raceGroups = ref.watch(favoriteRaceGroupsProvider);
    if (raceGroups.isEmpty) {
      return MessageView(
        icon: Icons.star_outline_rounded,
        title: context.l10n.favoritesEmptyTitle,
        hint: context.l10n.favoritesEmptyHint,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final showsExtendedColumns =
            constraints.maxWidth >= TeamTile.extendedColumnsBreakpoint;

        return ListView(
          children: [
            for (final raceGroup in raceGroups) ...[
              /* A single race needs no title */
              if (raceGroups.length > 1) _RaceTitle(raceId: raceGroup.raceId),
              for (final team in raceGroup.teams)
                TeamTile(
                  key: ValueKey(team.dossard),
                  team: team,
                  showsExtendedColumns: showsExtendedColumns,
                  onTap: () => context.push(AppRoutes.team(team.dossard)),
                ),
            ],
          ],
        );
      },
    );
  }
}

class _RaceTitle extends StatelessWidget {
  const _RaceTitle({required this.raceId});

  final String raceId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        raceId,
        style: context.textStyles.labelLarge?.copyWith(
          color: context.colors.onSurfaceVariant,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

/// Reminds a signed out user that the favorites are lost when the application is closed.
class _SignInHint extends StatelessWidget {
  const _SignInHint();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
          child: Row(
            children: [
              Icon(
                Icons.cloud_off_outlined,
                color: context.colors.onSurfaceVariant,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.favoritesSignInHint,
                  style: context.textStyles.bodySmall,
                ),
              ),
              TextButton(
                onPressed: () => context.push(AppRoutes.login),
                child: Text(context.l10n.signIn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
