import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/stat_tile.dart';
import 'package:le_mans_rollers_live_app/ui/team_detail/view_models/team_detail_viewmodel.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _placeholder = '–';

/// Pace of a team: its last lap with the difference to the previous one, its best lap and its average lap.
class LapPaceStats extends ConsumerWidget {
  const LapPaceStats({super.key, required this.team, this.isProminent = false});

  final Team team;

  /// Displays the figures larger, to be read from a distance.
  final bool isProminent;

  String _formatLapTime(Duration? lapTime) {
    return lapTime == null ? _placeholder : formatLapTime(lapTime);
  }

  /// The lap time with all its units, displayed when the pointer hovers it.
  String? _spellOutLapTime(BuildContext context, Duration? lapTime) {
    return lapTime == null ? null : context.formatDurationInFull(lapTime);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statistics = ref.watch(lapStatisticsProvider(team.dossard));
    final lastLapDelta = statistics.lastLapDelta;

    return StatGrid(
      minimumColumns: 3,
      minimumColumnWidth: 110,
      children: [
        StatTile(
          label: context.l10n.lastLap,
          value: _formatLapTime(team.lastLapTime),
          valueTooltip: _spellOutLapTime(context, team.lastLapTime),
          isProminent: isProminent,
          detail: lastLapDelta == null ? null : formatDelta(lastLapDelta),
          detailColor: _colorOfDelta(context, lastLapDelta),
          detailTooltip: lastLapDelta == null
              ? null
              : context.formatDurationInFull(lastLapDelta, isSigned: true),
        ),
        StatTile(
          label: context.l10n.bestLap,
          value: _formatLapTime(team.bestLapTime),
          valueTooltip: _spellOutLapTime(context, team.bestLapTime),
          isProminent: isProminent,
        ),
        StatTile(
          label: context.l10n.averageLap,
          value: _formatLapTime(statistics.averageLapTime),
          valueTooltip: _spellOutLapTime(context, statistics.averageLapTime),
          isProminent: isProminent,
        ),
      ],
    );
  }

  /// A lap shorter than the previous one is good news, a longer one is bad news.
  Color? _colorOfDelta(BuildContext context, Duration? delta) {
    if (delta == null || delta == Duration.zero) {
      return null;
    }

    return delta.isNegative
        ? context.liveColors.faster
        : context.liveColors.slower;
  }
}
