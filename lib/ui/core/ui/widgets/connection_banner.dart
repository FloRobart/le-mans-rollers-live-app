import 'package:flutter/material.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/ranking_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/locale_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/localization/value_formatter.dart';
import 'package:le_mans_rollers_live_app/ui/core/themes/live_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Timing data older than this when the server sends it means the timing system stopped updating.
const _timingStaleThreshold = Duration(minutes: 2);

/// Warns the user when the data on screen may be outdated, and says why.
///
/// Two different problems are told apart: the device lost its connection to the server,
/// or the server itself no longer receives anything from the timing system.
/// Nothing is displayed when the data is fresh.
class ConnectionBanner extends ConsumerWidget {
  const ConnectionBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasRankingFailed = ref.watch(
      rankingControllerProvider.select((ranking) => ranking.hasFailed),
    );
    final rankingLoadedAt = ref.watch(
      rankingControllerProvider.select((ranking) => ranking.loadedAt),
    );

    if (hasRankingFailed && rankingLoadedAt != null) {
      return _Banner(
        icon: Icons.wifi_off_rounded,
        message: context.l10n.connectionLost(
          context.formatTimeOfDay(rankingLoadedAt),
        ),
        onRetry: () => ref.read(rankingControllerProvider.notifier).refresh(),
      );
    }

    final staleSince = _findTimingStaleSince(
      ref.watch(raceEventControllerProvider),
    );
    if (staleSince != null) {
      return _Banner(
        icon: Icons.timer_off_outlined,
        message: context.l10n.timingStale(context.formatTimeOfDay(staleSince)),
      );
    }

    return const SizedBox.shrink();
  }

  /// Finds since when the timing system stopped updating during a race, null when it is up to date.
  DateTime? _findTimingStaleSince(LiveResource<RaceEvent> raceEventResource) {
    final raceEvent = raceEventResource.data;
    final receivedAt = raceEventResource.loadedAt;
    if (raceEvent == null ||
        receivedAt == null ||
        raceEventResource.hasFailed) {
      return null;
    }

    final serverTimeAtReception = receivedAt.add(raceEvent.clockOffset);
    final isTimingStale =
        serverTimeAtReception.difference(raceEvent.lastUpdatedAt) >
        _timingStaleThreshold;
    final isRaceRunning = raceEvent.races.any(
      (race) => race.phaseAt(serverTimeAtReception) == RacePhase.running,
    );

    return isTimingStale && isRaceRunning ? raceEvent.lastUpdatedAt : null;
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.icon, required this.message, this.onRetry});

  final IconData icon;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final onRetry = this.onRetry;
    final foreground = context.colors.onErrorContainer;

    return Material(
      color: context.colors.errorContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 20, color: foreground),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  message,
                  style: context.textStyles.bodySmall?.copyWith(
                    color: foreground,
                  ),
                ),
              ),
            ),
            if (onRetry != null)
              IconButton(
                onPressed: onRetry,
                tooltip: context.l10n.retry,
                icon: const Icon(Icons.refresh),
                color: foreground,
              ),
          ],
        ),
      ),
    );
  }
}
