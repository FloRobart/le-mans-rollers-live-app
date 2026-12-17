import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/live_timing/live_timing_usecase.dart';
import 'package:le_mans_rollers_live_app/routing/routes.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/current_lap_stopwatch.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/lap_pace_stats.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/next_passage_label.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Live part of the detail of a team: the stopwatch of its lap in progress and its pace.
class LiveLapCard extends StatelessWidget {
  const LiveLapCard({super.key, required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CurrentLapTitle(team: team, bottomSpacing: 4),
            CurrentLapStopwatch(
              team: team,
              style: context.textStyles.displayMedium?.copyWith(
                fontWeight: FontWeight.w900,
                fontFeatures: AppTheme.tabularFigures,
                color: context.colors.primary,
              ),
              idleBuilder: (context) => RacePhaseLabel(raceId: team.race),
            ),
            NextPassageLabel(team: team),
            const SizedBox(height: 16),
            LapPaceStats(team: team),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => context.push(AppRoutes.coach(team.dossard)),
              icon: const Icon(Icons.timer_outlined),
              label: Text(context.l10n.coachMode),
            ),
          ],
        ),
      ),
    );
  }
}

/// Title of the lap a team is skating, with its number.
///
/// Nothing is displayed while no lap is in progress: before the start, after the finish,
/// or while the timing of the team is unknown.
class CurrentLapTitle extends ConsumerWidget {
  const CurrentLapTitle({
    super.key,
    required this.team,
    this.bottomSpacing = 0,
  });

  final Team team;

  /// Space below the title, which disappears with it.
  final double bottomSpacing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final race = ref.watch(raceProvider(team.race));
    final liveTiming = ref.watch(liveTimingUseCaseProvider);

    return LiveClockBuilder(
      builder: (context, now) {
        final isLapInProgress =
            liveTiming.currentLapElapsed(team, race, now) != null;
        if (!isLapInProgress) {
          return const SizedBox.shrink();
        }

        return Padding(
          padding: EdgeInsets.only(bottom: bottomSpacing),
          child: Text(
            '${context.l10n.currentLap} · ${context.l10n.lapNumber(team.lapsCount + 1)}'
                .toUpperCase(),
            style: context.textStyles.labelLarge?.copyWith(
              color: context.colors.onSurfaceVariant,
              letterSpacing: 0.6,
            ),
          ),
        );
      },
    );
  }
}

/// Tells why no lap is in progress: the race is over, or it did not start yet.
class RacePhaseLabel extends ConsumerWidget {
  const RacePhaseLabel({super.key, required this.raceId, this.style});

  final String raceId;
  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final race = ref.watch(raceProvider(raceId));
    final liveTiming = ref.watch(liveTimingUseCaseProvider);

    return LiveClockBuilder(
      builder: (context, now) {
        final isFinished = liveTiming.phaseOf(race, now) == RacePhase.finished;

        return Text(
          isFinished ? context.l10n.raceFinished : context.l10n.raceNotStarted,
          style: (style ?? context.textStyles.headlineMedium)?.copyWith(
            fontWeight: FontWeight.w800,
            color: context.colors.onSurfaceVariant,
          ),
        );
      },
    );
  }
}
