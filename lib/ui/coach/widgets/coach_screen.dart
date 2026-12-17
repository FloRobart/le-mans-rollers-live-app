import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/data/services/device/screen_awake_service.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_detail.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/coach/widgets/coach_stopwatch.dart';
import 'package:le_mans_rollers_live_app/ui/coach/widgets/recent_laps_card.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/centered_content.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/stat_tile.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/state_views.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/lap_pace_stats.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/team_gaps_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _placeholder = '–';

/// Screen made for a coach at the edge of the track: everything about one team, readable at a glance.
///
/// The stopwatch of the lap in progress takes most of the screen, and the screen stays on.
class CoachScreen extends ConsumerStatefulWidget {
  const CoachScreen({super.key, required this.dossard});

  final String dossard;

  @override
  ConsumerState<CoachScreen> createState() => _CoachScreenState();
}

class _CoachScreenState extends ConsumerState<CoachScreen> {
  late final ScreenAwakeService _screenAwakeService;

  @override
  void initState() {
    super.initState();
    _screenAwakeService = ref.read(screenAwakeServiceProvider);
    _screenAwakeService.keepAwake();
  }

  @override
  void dispose() {
    _screenAwakeService.release();
    super.dispose();
  }

  /// Goes back to the detail of the team, even when the coach mode was opened from a link.
  void _goBack() {
    context.canPop()
        ? context.pop()
        : context.go(AppRoutes.team(widget.dossard));
  }

  @override
  Widget build(BuildContext context) {
    /* The moment of the last refresh is not displayed. Selecting only what is displayed avoids rebuilding
       the whole screen at every refresh that brings no new lap */
    final displayedState = ref.watch(
      teamDetailControllerProvider(widget.dossard).select(
        (resource) => (
          teamDetail: resource.data,
          isLoading: resource.isLoading,
          isLoaded: resource.isLoaded,
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: _goBack),
        title: Text('${context.l10n.coachMode} · #${widget.dossard}'),
      ),
      body: CenteredContent(
        child: _buildBody(
          displayedState.teamDetail,
          displayedState.isLoading,
          displayedState.isLoaded,
        ),
      ),
    );
  }

  Widget _buildBody(TeamDetail? teamDetail, bool isLoading, bool isLoaded) {
    if (isLoading) {
      return const LoadingView();
    }

    if (!isLoaded) {
      return LoadingErrorView(
        onRetry: () => ref
            .read(teamDetailControllerProvider(widget.dossard).notifier)
            .refresh(),
      );
    }

    if (teamDetail == null) {
      return MessageView(
        icon: Icons.person_search_outlined,
        title: context.l10n.teamNotFound,
        hint: context.l10n.teamNotFoundHint(widget.dossard),
      );
    }

    return _CoachContent(teamDetail: teamDetail);
  }
}

class _CoachContent extends StatelessWidget {
  const _CoachContent({required this.teamDetail});

  final TeamDetail teamDetail;

  static const _sectionSpacing = SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    final team = teamDetail.team;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Text(
          team.teamName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        _sectionSpacing,
        CoachStopwatch(team: team),
        _sectionSpacing,
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LapPaceStats(team: team, isProminent: true),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(),
                ),
                StatGrid(
                  minimumColumns: 3,
                  minimumColumnWidth: 110,
                  children: [
                    StatTile(
                      label: context.l10n.generalRank,
                      value: team.generalRank?.toString() ?? _placeholder,
                      isProminent: true,
                    ),
                    StatTile(
                      label: context.l10n.categoryRank,
                      value: team.categoryRank?.toString() ?? _placeholder,
                      isProminent: true,
                    ),
                    StatTile(
                      label: context.l10n.laps,
                      value: '${team.lapsCount}',
                      isProminent: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        _sectionSpacing,
        TeamGapsCard(dossard: team.dossard),
        _sectionSpacing,
        RecentLapsCard(laps: teamDetail.laps),
        _sectionSpacing,
        Row(
          children: [
            Icon(
              Icons.lightbulb_outline_rounded,
              size: 16,
              color: context.colors.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l10n.screenStaysOn,
                style: context.textStyles.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
