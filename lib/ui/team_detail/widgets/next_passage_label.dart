import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/live_timing/live_timing_usecase.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/team_detail/team_detail_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Countdown to the next passage of a team, estimated from its recent pace.
///
/// It tells a relay when to get ready. Once the estimated time is over, it shows
/// how late the team is. Nothing is displayed while the pace of the team is unknown.
class NextPassageLabel extends ConsumerWidget {
  const NextPassageLabel({super.key, required this.team, this.style});

  final Team team;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final race = ref.watch(raceProvider(team.race));
    final statistics = ref.watch(lapStatisticsProvider(team.dossard));
    final liveTiming = ref.watch(liveTimingUseCaseProvider);

    final lapStartedAt = liveTiming.lapStartOf(team, race);
    final nextPassageAt = ref
        .watch(teamDetailUseCaseProvider)
        .estimateNextPassage(lapStartedAt, statistics);
    if (nextPassageAt == null) {
      return const SizedBox.shrink();
    }

    final baseStyle = (style ?? context.textStyles.bodyMedium)?.copyWith(
      fontFeatures: AppTheme.tabularFigures,
    );

    return LiveClockBuilder(
      builder: (context, now) {
        final isRacing = liveTiming.currentLapElapsed(team, race, now) != null;
        if (!isRacing) {
          return const SizedBox.shrink();
        }

        final remaining = nextPassageAt.difference(now);
        final countdown = formatStopwatch(remaining.abs());
        final isLate = remaining.isNegative;
        final estimate = isLate
            ? context.l10n.nextPassageLate(countdown)
            : context.l10n.nextPassageIn(countdown);

        return DurationTooltip(
          duration: remaining.abs(),
          withMilliseconds: false,
          child: Text(
            '${context.l10n.nextPassage} $estimate',
            style: baseStyle?.copyWith(
              color: isLate
                  ? context.liveColors.slower
                  : context.colors.onSurfaceVariant,
            ),
          ),
        );
      },
    );
  }
}
