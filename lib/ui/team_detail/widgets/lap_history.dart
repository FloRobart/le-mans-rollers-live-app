import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';

const _placeholder = '–';
const _rowHeight = 44.0;

/* Widths of the columns, shared by the header and the rows */
const _lapColumnWidth = 52.0;
const _lapTimeColumnWidth = 92.0;
const _deltaColumnWidth = 84.0;

/// Sliver listing every lap of a team, the most recent first.
///
/// Each lap shows when the team crossed the line, how long the lap took and how it compares
/// to the previous one. The rows are built lazily while scrolling.
class LapHistory extends StatelessWidget {
  const LapHistory({super.key, required this.laps});

  /// Laps sorted from the first to the last one.
  final List<Lap> laps;

  @override
  Widget build(BuildContext context) {
    return DecoratedSliver(
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLow,
        border: Border.all(color: context.colors.outlineVariant),
        borderRadius: BorderRadius.circular(AppTheme.cornerRadius),
      ),
      sliver: SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        sliver: SliverMainAxisGroup(
          slivers: [
            SliverToBoxAdapter(child: _Header(hasLaps: laps.isNotEmpty)),
            SliverFixedExtentList.builder(
              itemExtent: _rowHeight,
              itemCount: laps.length,
              itemBuilder: (context, index) {
                /* The list is displayed in reverse order: the row 0 is the last lap */
                final lapIndex = laps.length - 1 - index;

                return LapRow(
                  lap: laps[lapIndex],
                  previousLap: lapIndex > 0 ? laps[lapIndex - 1] : null,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.hasLaps});

  final bool hasLaps;

  @override
  Widget build(BuildContext context) {
    final columnStyle = context.textStyles.labelMedium?.copyWith(
      color: context.colors.onSurfaceVariant,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.lapHistory, style: context.textStyles.titleMedium),
        const SizedBox(height: 12),
        if (!hasLaps)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(context.l10n.noLapYet, style: columnStyle),
          ),
        if (hasLaps)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              children: [
                SizedBox(
                  width: _lapColumnWidth,
                  child: Text(context.l10n.lapColumn, style: columnStyle),
                ),
                Expanded(
                  child: Text(context.l10n.passageColumn, style: columnStyle),
                ),
                SizedBox(
                  width: _lapTimeColumnWidth,
                  child: Text(
                    context.l10n.lapTimeColumn,
                    style: columnStyle,
                    textAlign: TextAlign.end,
                  ),
                ),
                SizedBox(
                  width: _deltaColumnWidth,
                  child: Text(
                    context.l10n.deltaColumn,
                    style: columnStyle,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Row of a lap: its number, when it ended, how long it took and how it compares to the previous lap.
class LapRow extends StatelessWidget {
  const LapRow({super.key, required this.lap, required this.previousLap});

  final Lap lap;

  /// Lap completed just before, null for the first lap.
  final Lap? previousLap;

  @override
  Widget build(BuildContext context) {
    final lapTime = lap.lapTime;
    final previousLapTime = previousLap?.lapTime;
    final delta = lapTime == null || previousLapTime == null
        ? null
        : lapTime - previousLapTime;
    final numericStyle = context.textStyles.bodyMedium?.copyWith(
      fontFeatures: AppTheme.tabularFigures,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.colors.outlineVariant)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: _lapColumnWidth,
            child: Text(
              '${lap.lapNumber}',
              style: numericStyle?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: Text(
              context.formatTimeOfDay(lap.passageAt),
              style: numericStyle?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(
            width: _lapTimeColumnWidth,
            child: DurationTooltip(
              duration: lapTime,
              child: Text(
                lapTime == null ? _placeholder : formatLapTime(lapTime),
                style: numericStyle?.copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.end,
              ),
            ),
          ),
          SizedBox(
            width: _deltaColumnWidth,
            child: DurationTooltip(
              duration: delta,
              isSigned: true,
              child: Text(
                delta == null ? _placeholder : formatDelta(delta),
                style: numericStyle?.copyWith(
                  color: _colorOfDelta(context, delta),
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// A lap shorter than the previous one is good news, a longer one is bad news.
  Color _colorOfDelta(BuildContext context, Duration? delta) {
    if (delta == null || delta == Duration.zero) {
      return context.colors.onSurfaceVariant;
    }

    return delta.isNegative
        ? context.liveColors.faster
        : context.liveColors.slower;
  }
}
