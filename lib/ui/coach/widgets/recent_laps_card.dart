import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/widgets/lap_history.dart';

/// Number of laps enough to see the trend of the pace without scrolling.
const _recentLapsCount = 5;
const _rowHeight = 44.0;

/// Last laps of a team, the most recent first. Nothing is displayed while no lap is completed.
class RecentLapsCard extends StatelessWidget {
  const RecentLapsCard({super.key, required this.laps});

  /// Laps sorted from the first to the last one.
  final List<Lap> laps;

  @override
  Widget build(BuildContext context) {
    if (laps.isEmpty) {
      return const SizedBox.shrink();
    }

    final firstRecentLapIndex = laps.length > _recentLapsCount
        ? laps.length - _recentLapsCount
        : 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.lastLaps, style: context.textStyles.titleMedium),
            const SizedBox(height: 8),
            for (
              var lapIndex = laps.length - 1;
              lapIndex >= firstRecentLapIndex;
              lapIndex--
            )
              SizedBox(
                height: _rowHeight,
                child: LapRow(
                  lap: laps[lapIndex],
                  previousLap: lapIndex > 0 ? laps[lapIndex - 1] : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
