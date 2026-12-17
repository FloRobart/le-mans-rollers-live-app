import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team_insights.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Teams ranked just before and just after a team, with what separates them: laps or time.
///
/// Nothing is displayed for a team that is not ranked.
class TeamGapsCard extends ConsumerWidget {
  const TeamGapsCard({super.key, required this.dossard});

  final String dossard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gaps = ref.watch(teamGapsProvider(dossard));
    final ahead = gaps.ahead;
    final behind = gaps.behind;

    if (ahead == null && behind == null) {
      return const SizedBox.shrink();
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          if (ahead != null) _GapRow(label: context.l10n.teamAhead, gap: ahead),
          if (ahead != null && behind != null) const Divider(),
          if (behind != null)
            _GapRow(label: context.l10n.teamBehind, gap: behind),
        ],
      ),
    );
  }
}

class _GapRow extends StatelessWidget {
  const _GapRow({required this.label, required this.gap});

  final String label;
  final TeamGap gap;

  /// Teams in different laps are separated by laps, teams in the same lap by time: null for laps.
  Duration? get _timeGap => gap.lapsDifference > 0 ? null : gap.timeDifference;

  String _formatGap(BuildContext context) {
    final timeGap = _timeGap;
    if (timeGap == null) {
      return context.l10n.gapLaps(gap.lapsDifference);
    }

    return context.formatGap(timeGap);
  }

  /// Tells what the gap measures when the pointer hovers it, with the exact time between the two teams.
  Widget _withExplanation(BuildContext context, {required Widget gapText}) {
    final timeGap = _timeGap;
    if (timeGap == null) {
      return Tooltip(message: context.l10n.gapLapsTooltip, child: gapText);
    }

    return DurationTooltip(
      duration: timeGap,
      meaning: context.l10n.gapTimeTooltip,
      child: gapText,
    );
  }

  @override
  Widget build(BuildContext context) {
    final neighbor = gap.neighbor;

    return InkWell(
      onTap: () => context.push(AppRoutes.team(neighbor.dossard)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: context.textStyles.labelMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${neighbor.generalRank} · ${neighbor.teamName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            _withExplanation(
              context,
              gapText: Text(
                _formatGap(context),
                style: context.textStyles.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontFeatures: AppTheme.tabularFigures,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right_rounded,
              color: context.colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
