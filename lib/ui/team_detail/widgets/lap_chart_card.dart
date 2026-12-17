import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';
import 'package:le_mans_rollers_live_app/utils/duration_statistics.dart';

/// A chart needs at least two points to draw a line.
const _minimumLapsForChart = 2;

/// Laps longer than this many times the usual lap are cut at the top of the chart:
/// a single break of several hours would otherwise flatten every other lap.
const _tallestLapFactor = 1.6;

const _chartHeight = 190.0;

/// Chart of the lap times of a team, showing at a glance how its pace evolves.
///
/// Nothing is displayed while the team has too few timed laps.
class LapChartCard extends StatelessWidget {
  const LapChartCard({super.key, required this.laps});

  final List<Lap> laps;

  @override
  Widget build(BuildContext context) {
    final timedLaps = laps.where((lap) => lap.lapTime != null).toList();
    if (timedLaps.length < _minimumLapsForChart) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 16, 20, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                context.l10n.lapChartTitle,
                style: context.textStyles.titleMedium,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: _chartHeight,
              child: _LapChart(timedLaps: timedLaps),
            ),
          ],
        ),
      ),
    );
  }
}

class _LapChart extends StatelessWidget {
  const _LapChart({required this.timedLaps});

  /// Laps whose duration is known, sorted from the first to the last one.
  final List<Lap> timedLaps;

  static const double _secondsPadding = 10;

  @override
  Widget build(BuildContext context) {
    final lapSeconds = timedLaps
        .map((lap) => lap.lapTime!.inMilliseconds / 1000)
        .toList();
    final usualLapSeconds =
        medianDuration(
          timedLaps.map((lap) => lap.lapTime!).toList(),
        )!.inMilliseconds /
        1000;

    final highestSeconds =
        min(lapSeconds.reduce(max), usualLapSeconds * _tallestLapFactor) +
        _secondsPadding;
    final lowestSeconds = max(0.0, lapSeconds.reduce(min) - _secondsPadding);

    final lineColor = context.colors.primary;
    final axisStyle = context.textStyles.labelSmall?.copyWith(
      color: context.colors.onSurfaceVariant,
    );

    return LineChart(
      LineChartData(
        minY: lowestSeconds,
        maxY: highestSeconds,
        clipData: const FlClipData.all(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          getDrawingHorizontalLine: (_) =>
              FlLine(color: context.colors.outlineVariant, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 48,
              minIncluded: false,
              maxIncluded: false,
              getTitlesWidget: (seconds, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  formatStopwatch(Duration(seconds: seconds.round())),
                  style: axisStyle,
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 26,
              interval: _lapNumberInterval(timedLaps.length),
              getTitlesWidget: (lapNumber, meta) => SideTitleWidget(
                meta: meta,
                child: Text('${lapNumber.round()}', style: axisStyle),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (_) => context.colors.inverseSurface,
            getTooltipItems: (touchedSpots) => [
              for (final touchedSpot in touchedSpots)
                _buildTooltip(context, touchedSpot),
            ],
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [
              for (var index = 0; index < timedLaps.length; index++)
                FlSpot(
                  timedLaps[index].lapNumber.toDouble(),
                  min(lapSeconds[index], highestSeconds),
                ),
            ],
            color: lineColor,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: lineColor.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }

  /// Spaces the lap numbers of the horizontal axis so that about six of them are displayed.
  double _lapNumberInterval(int lapsCount) {
    return max(1, (lapsCount / 6).ceil()).toDouble();
  }

  /// The tooltip shows the real lap time, even for a lap cut at the top of the chart, then the same time
  /// spelled out with its units.
  LineTooltipItem _buildTooltip(BuildContext context, LineBarSpot touchedSpot) {
    final lap = timedLaps[touchedSpot.spotIndex];
    final lapTime = lap.lapTime!;

    return LineTooltipItem(
      '${context.l10n.lapNumber(lap.lapNumber)}\n${formatLapTime(lapTime)}\n${context.formatDurationInFull(lapTime)}',
      context.textStyles.labelMedium!.copyWith(
        color: context.colors.onInverseSurface,
      ),
    );
  }
}
