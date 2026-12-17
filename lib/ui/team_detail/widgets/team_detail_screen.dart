import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/favorite_button.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/lap_chart_card.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/lap_history.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/live_lap_card.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_gaps_card.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_header.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_stats_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen following a single team: its position, its pace and every lap it completed.
class TeamDetailScreen extends ConsumerWidget {
  const TeamDetailScreen({super.key, required this.dossard});

  final String dossard;

  /// Goes back to the previous screen, or to the ranking when the screen was opened from a link.
  void _goBack(BuildContext context) {
    context.canPop() ? context.pop() : context.go(AppRoutes.ranking);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /* The moment of the last refresh is not displayed. Selecting only what is displayed avoids rebuilding
       the whole screen, chart included, at every refresh that brings no new lap */
    final displayedState = ref.watch(
      teamDetailControllerProvider(dossard).select(
        (resource) => (
          teamDetail: resource.data,
          isLoading: resource.isLoading,
          isLoaded: resource.isLoaded,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => _goBack(context)),
        title: Text('#$dossard'),
        actions: [
          FavoriteButton(dossard: dossard),
          const SizedBox(width: 4),
        ],
      ),
      body: CenteredContent(
        child: _buildBody(
          context,
          ref,
          displayedState.teamDetail,
          displayedState.isLoading,
          displayedState.isLoaded,
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    TeamDetail? teamDetail,
    bool isLoading,
    bool isLoaded,
  ) {
    if (isLoading) {
      return const LoadingView();
    }

    if (!isLoaded) {
      return LoadingErrorView(
        onRetry: () =>
            ref.read(teamDetailControllerProvider(dossard).notifier).refresh(),
      );
    }

    if (teamDetail == null) {
      return MessageView(
        icon: Icons.person_search_outlined,
        title: context.l10n.teamNotFound,
        hint: context.l10n.teamNotFoundHint(dossard),
      );
    }

    return _TeamDetailContent(teamDetail: teamDetail);
  }
}

class _TeamDetailContent extends StatelessWidget {
  const _TeamDetailContent({required this.teamDetail});

  final TeamDetail teamDetail;

  static const _sectionSpacing = SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    final team = teamDetail.team;

    /* The lap history is a lazy list: a team can complete hundreds of laps in 24 hours */
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          sliver: SliverList.list(
            children: [
              TeamHeader(team: team),
              _sectionSpacing,
              LiveLapCard(team: team),
              _sectionSpacing,
              TeamStatsCard(team: team),
              _sectionSpacing,
              TeamGapsCard(dossard: team.dossard),
              _sectionSpacing,
              LapChartCard(laps: teamDetail.laps),
              _sectionSpacing,
            ],
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          sliver: LapHistory(laps: teamDetail.laps),
        ),
      ],
    );
  }
}
