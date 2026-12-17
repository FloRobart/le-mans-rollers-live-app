import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/stat_tile.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';

/// Figures of a team since the start of the race: laps, distance, average speed and race time.
class TeamStatsCard extends StatelessWidget {
  const TeamStatsCard({super.key, required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: StatGrid(
          children: [
            StatTile(label: context.l10n.laps, value: '${team.lapsCount}'),
            StatTile(
              label: context.l10n.distance,
              value: context.formatDistance(team.distanceKm),
            ),
            StatTile(
              label: context.l10n.averageSpeed,
              value: context.formatSpeed(team.averageSpeedKmh),
            ),
            StatTile(
              label: context.l10n.totalTime,
              value: formatStopwatch(team.totalTime),
              valueTooltip: context.formatDurationInFull(
                team.totalTime,
                withMilliseconds: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
