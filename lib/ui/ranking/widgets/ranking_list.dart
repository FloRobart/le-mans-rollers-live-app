import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/team_tile.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Teams of the selected race matching the filters.
///
/// Only the rows on screen are built, so the list stays smooth with hundreds of teams.
class RankingList extends ConsumerWidget {
  const RankingList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teams = ref.watch(visibleTeamsProvider);

    if (teams.isEmpty) {
      return MessageView(
        icon: Icons.search_off_rounded,
        title: context.l10n.noTeamFound,
        hint: context.l10n.noTeamFoundHint,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final showsExtendedColumns =
            constraints.maxWidth >= TeamTile.extendedColumnsBreakpoint;

        return RefreshIndicator(
          onRefresh: () =>
              ref.read(rankingControllerProvider.notifier).refresh(),
          child: ListView.builder(
            itemExtent: TeamTile.height,
            itemCount: teams.length + 1,
            itemBuilder: (context, index) {
              if (index == teams.length) {
                return _TeamsCount(count: teams.length);
              }

              final team = teams[index];

              return TeamTile(
                key: ValueKey(team.dossard),
                team: team,
                showsExtendedColumns: showsExtendedColumns,
                onTap: () => context.push(AppRoutes.team(team.dossard)),
              );
            },
          ),
        );
      },
    );
  }
}

/// Number of teams listed, displayed after the last one.
class _TeamsCount extends StatelessWidget {
  const _TeamsCount({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        context.l10n.teamsCount(count),
        style: context.textStyles.bodySmall?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
