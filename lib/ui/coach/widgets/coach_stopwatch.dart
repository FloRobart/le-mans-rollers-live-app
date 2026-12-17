import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/current_lap_stopwatch.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/live_lap_card.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/next_passage_label.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Stopwatch of the lap in progress, as large as the screen allows.
///
/// It changes color once the lap lasts longer than the recent pace of the team:
/// the coach sees that something is going wrong without having to compare numbers.
class CoachStopwatch extends ConsumerWidget {
  const CoachStopwatch({super.key, required this.team});

  final Team team;

  static const double _stopwatchHeight = 150;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expectedLapTime = ref.watch(
      lapStatisticsProvider(
        team.dossard,
      ).select((statistics) => statistics.expectedLapTime),
    );

    final stopwatchStyle = TextStyle(
      fontSize: 200,
      height: 1,
      fontWeight: FontWeight.w900,
      fontFeatures: AppTheme.tabularFigures,
      color: context.colors.primary,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CurrentLapTitle(team: team, bottomSpacing: 8),
            SizedBox(
              height: _stopwatchHeight,
              width: double.infinity,
              child: FittedBox(
                child: CurrentLapStopwatch(
                  team: team,
                  styleBuilder: (elapsed) {
                    final isSlowerThanExpected =
                        expectedLapTime != null && elapsed > expectedLapTime;

                    return isSlowerThanExpected
                        ? stopwatchStyle.copyWith(
                            color: context.liveColors.slower,
                          )
                        : stopwatchStyle;
                  },
                  idleBuilder: (context) =>
                      RacePhaseLabel(raceId: team.race, style: stopwatchStyle),
                ),
              ),
            ),
            const SizedBox(height: 8),
            NextPassageLabel(team: team, style: context.textStyles.titleMedium),
          ],
        ),
      ),
    );
  }
}
