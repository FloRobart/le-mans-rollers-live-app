import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/teams/team.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/current_lap_stopwatch.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/favorite_button.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/nationality_flag.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';

const _placeholder = '–';

/// Row of a team in a ranking: rank, identity, progress, live stopwatch and favorite star.
///
/// Every row has the same [height], which lets a list of hundreds of teams scroll smoothly:
/// the list knows where each row is without having to build it.
class TeamTile extends StatelessWidget {
  const TeamTile({
    super.key,
    required this.team,
    required this.onTap,
    this.showsExtendedColumns = false,
  });

  static const double height = 76;

  /// Width from which a list has enough room for the extended columns.
  static const double extendedColumnsBreakpoint = 720;

  final Team team;
  final VoidCallback onTap;

  /// Adds the distance, the average speed and the best lap, on screens wide enough.
  final bool showsExtendedColumns;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: height,
        padding: const EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: context.colors.outlineVariant),
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 48, child: _RankAndDossard(team: team)),
            const SizedBox(width: 8),
            Expanded(child: _Identity(team: team)),
            if (showsExtendedColumns) ..._buildExtendedColumns(context),
            const SizedBox(width: 6),

            /* The stopwatch changes every second. A box of fixed size around it confines that change:
               the rest of the row is neither laid out nor painted again */
            SizedBox(
              width: 68,
              height: double.infinity,
              child: RepaintBoundary(child: _Timing(team: team)),
            ),
            FavoriteButton(dossard: team.dossard),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildExtendedColumns(BuildContext context) {
    final bestLapTime = team.bestLapTime;

    return [
      _LabeledValue(
        label: context.l10n.distance,
        value: context.formatDistance(team.distanceKm),
      ),
      _LabeledValue(
        label: context.l10n.averageSpeed,
        value: context.formatSpeed(team.averageSpeedKmh),
      ),
      _LabeledValue(
        label: context.l10n.bestLap,
        value: bestLapTime == null ? _placeholder : formatLapTime(bestLapTime),
        duration: bestLapTime,
      ),
    ];
  }
}

/// Rank of the team in its race, above its dossard.
class _RankAndDossard extends StatelessWidget {
  const _RankAndDossard({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    final rank = team.generalRank;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          rank?.toString() ?? _placeholder,
          maxLines: 1,
          style: context.textStyles.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            fontFeatures: AppTheme.tabularFigures,
            color: context.liveColors.ofRank(rank),
          ),
        ),
        const SizedBox(height: 2),
        DossardBadge(dossard: team.dossard),
      ],
    );
  }
}

/// Dossard of a team, displayed like the number worn by the skaters.
class DossardBadge extends StatelessWidget {
  const DossardBadge({super.key, required this.dossard});

  final String dossard;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '#$dossard',
        maxLines: 1,
        style: context.textStyles.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          fontFeatures: AppTheme.tabularFigures,
          color: context.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Flag and name of the team, above its laps count and its category.
class _Identity extends StatelessWidget {
  const _Identity({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    final categoryRank = team.categoryRank;
    final category = categoryRank == null
        ? team.category
        : '${team.category} ($categoryRank)';

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            NationalityFlag(nationalityCode: team.nationalityCode),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                team.teamName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          '${context.l10n.lapsCount(team.lapsCount)} · $category',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.bodySmall?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

/// Stopwatch of the lap in progress above the last lap time.
/// When the team is not racing, its race time replaces the stopwatch.
class _Timing extends StatelessWidget {
  const _Timing({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    final lastLapTime = team.lastLapTime;
    final timeStyle = context.textStyles.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
      fontFeatures: AppTheme.tabularFigures,
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CurrentLapStopwatch(
          team: team,
          style: timeStyle?.copyWith(color: context.colors.primary),
          idleBuilder: (context) => DurationTooltip(
            duration: team.lapsCount == 0 ? null : team.totalTime,
            withMilliseconds: false,
            child: Text(
              team.lapsCount == 0
                  ? _placeholder
                  : formatStopwatch(team.totalTime),
              maxLines: 1,
              style: timeStyle?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        DurationTooltip(
          duration: lastLapTime,
          child: Text(
            lastLapTime == null ? _placeholder : formatLapTime(lastLapTime),
            maxLines: 1,
            style: context.textStyles.bodySmall?.copyWith(
              fontFeatures: AppTheme.tabularFigures,
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

/// Value of an extended column above the name of the column.
class _LabeledValue extends StatelessWidget {
  const _LabeledValue({
    required this.label,
    required this.value,
    this.duration,
  });

  final String label;
  final String value;

  /// Time behind the value, spelled out with its units when the pointer hovers it.
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          DurationTooltip(
            duration: duration,
            child: Text(
              value,
              maxLines: 1,
              style: context.textStyles.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                fontFeatures: AppTheme.tabularFigures,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textStyles.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
