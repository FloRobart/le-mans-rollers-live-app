import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/theme.dart';
import 'package:le_mans_rollers_live_app/ui/core/ui/widgets/duration_tooltip.dart';
import 'package:le_mans_rollers_live_app/ui/ranking/view_models/ranking_viewmodel.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Top of the ranking: the choice of the race and the progress of the selected one.
class RaceHeader extends ConsumerWidget {
  const RaceHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final raceIds = ref.watch(raceIdsProvider);
    final selectedRaceId = ref.watch(selectedRaceIdProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
      child: Row(
        children: [
          /* A single race needs no selector */
          if (raceIds.length > 1) ...[
            _RaceSelector(raceIds: raceIds, selectedRaceId: selectedRaceId),
            const SizedBox(width: 14),
          ],
          if (selectedRaceId != null)
            Expanded(child: _RaceProgress(raceId: selectedRaceId)),
        ],
      ),
    );
  }
}

class _RaceSelector extends ConsumerWidget {
  const _RaceSelector({required this.raceIds, required this.selectedRaceId});

  final List<String> raceIds;
  final String? selectedRaceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SegmentedButton<String>(
      showSelectedIcon: false,
      style: const ButtonStyle(visualDensity: VisualDensity.compact),
      segments: [
        for (final raceId in raceIds)
          ButtonSegment(value: raceId, label: Text(raceId)),
      ],
      selected: {?selectedRaceId},
      emptySelectionAllowed: true,
      onSelectionChanged: (selection) {
        if (selection.isNotEmpty) {
          ref.read(chosenRaceIdProvider.notifier).chooseRace(selection.first);
        }
      },
    );
  }
}

/// Stage of a race above its clocks: time elapsed and time remaining while it is running.
class _RaceProgress extends ConsumerWidget {
  const _RaceProgress({required this.raceId});

  final String raceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final race = ref.watch(raceProvider(raceId));
    if (race == null) {
      return const SizedBox.shrink();
    }

    return LiveClockBuilder(
      builder: (context, now) {
        switch (race.phaseAt(now)) {
          case RacePhase.notStarted:
            return _buildNotStarted(context, race, now);
          case RacePhase.running:
            return _buildRunning(context, race, now);
          case RacePhase.finished:
            return _PhaseLabel(
              icon: Icons.flag_rounded,
              label: context.l10n.raceFinished,
            );
        }
      },
    );
  }

  Widget _buildNotStarted(BuildContext context, Race race, DateTime now) {
    final startAt = race.startAt;

    return _PhaseLabel(
      icon: Icons.schedule_rounded,
      label: context.l10n.raceNotStarted,
      clocks: [
        if (startAt != null)
          _RaceClock(
            icon: Icons.hourglass_top_rounded,
            meaning: context.l10n.raceStartsIn,
            time: startAt.difference(now),
          ),
      ],
    );
  }

  Widget _buildRunning(BuildContext context, Race race, DateTime now) {
    final startAt = race.startAt;
    final endAt = race.endAt;

    return _PhaseLabel(
      icon: Icons.circle,
      iconSize: 10,
      color: context.liveColors.live,
      label: context.l10n.raceLive,
      clocks: [
        if (startAt != null)
          _RaceClock(
            icon: Icons.timer_outlined,
            meaning: context.l10n.raceElapsed,
            time: now.difference(startAt),
          ),
        if (endAt != null)
          _RaceClock(
            icon: Icons.hourglass_bottom_rounded,
            meaning: context.l10n.raceRemaining,
            time: endAt.difference(now),
          ),
      ],
    );
  }
}

class _PhaseLabel extends StatelessWidget {
  const _PhaseLabel({
    required this.icon,
    required this.label,
    this.clocks = const [],
    this.color,
    this.iconSize = 16,
  });

  final IconData icon;
  final double iconSize;
  final String label;

  /// Clocks displayed under the label.
  final List<Widget> clocks;

  /// Color of the icon and of the label, the muted text color when null.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final labelColor = color ?? context.colors.onSurfaceVariant;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: iconSize, color: labelColor),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.labelLarge?.copyWith(
                  color: labelColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        if (clocks.isNotEmpty) ...[
          const SizedBox(height: 2),
          Wrap(spacing: 12, children: clocks),
        ],
      ],
    );
  }
}

/// A clock of the race. An icon stands for its meaning to stay short on a phone,
/// the meaning itself being given by a tooltip.
class _RaceClock extends StatelessWidget {
  const _RaceClock({
    required this.icon,
    required this.meaning,
    required this.time,
  });

  final IconData icon;
  final String meaning;
  final Duration time;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.onSurfaceVariant;

    return DurationTooltip(
      duration: time,
      meaning: meaning,
      withMilliseconds: false,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 3),
          Text(
            formatStopwatch(time),
            style: context.textStyles.bodySmall?.copyWith(
              color: color,
              fontFeatures: AppTheme.tabularFigures,
            ),
          ),
        ],
      ),
    );
  }
}
