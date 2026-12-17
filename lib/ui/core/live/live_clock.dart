import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/race_event_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the clock shared by every live timer of the application.
final liveClockProvider = Provider<LiveClock>((ref) {
  final liveClock = LiveClock();
  ref.onDispose(liveClock.dispose);

  ref.listen(
    raceEventControllerProvider.select(
      (raceEvent) => raceEvent.data?.clockOffset,
    ),
    (_, clockOffset) => liveClock.correctOffset(clockOffset ?? Duration.zero),
    fireImmediately: true,
  );

  return liveClock;
});

/// Clock ticking every second and giving the time of the server.
///
/// A single timer drives every running stopwatch on screen, whatever their number, and it only
/// runs while at least one widget listens to it. The time is corrected by [offset] because the
/// clock of a phone can be seconds away from the clock of the timing system.
///
/// Each tick moves the time forward by exactly one second, even when the timer fires late because
/// the device is busy: a stopwatch read from this clock never skips nor repeats a second.
class LiveClock extends ChangeNotifier implements ValueListenable<DateTime> {
  LiveClock({this._readDeviceTime = DateTime.now});

  static const _tickInterval = Duration(seconds: 1);

  /// Each measure of the offset varies with the latency of the network. Applying such small variations
  /// would make the stopwatches skip or repeat a second without making them any more accurate.
  static const _minimumOffsetCorrection = Duration(milliseconds: 500);

  final DateTime Function() _readDeviceTime;

  Duration _offset = Duration.zero;
  Timer? _timer;

  /// Time of the device at the last tick, as it was scheduled: the delay of the timer is left out.
  /// Null while the clock is not ticking.
  DateTime? _lastTickAt;

  /// Difference between the clock of the server and the clock of the device.
  Duration get offset => _offset;

  /// Current time of the server. While the clock ticks, it is the time of the last tick,
  /// so that every stopwatch on screen shows the same moment.
  @override
  DateTime get value => (_lastTickAt ?? _readDeviceTime()).add(_offset);

  /// Takes into account a new measure of the difference between the clock of the server and the clock of the device.
  void correctOffset(Duration measuredOffset) {
    if ((measuredOffset - _offset).abs() < _minimumOffsetCorrection) {
      return;
    }

    _offset = measuredOffset;
  }

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);

    if (_timer == null) {
      _startTicking();
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);

    if (!hasListeners) {
      _stopTicking();
    }
  }

  @override
  void dispose() {
    _stopTicking();
    super.dispose();
  }

  void _startTicking() {
    final startedAt = _readDeviceTime();

    _lastTickAt = startedAt;
    _scheduleTickAfter(startedAt);
  }

  void _stopTicking() {
    _timer?.cancel();
    _timer = null;
    _lastTickAt = null;
  }

  void _scheduleTickAfter(DateTime lastTickAt) {
    final scheduledTickAt = lastTickAt.add(_tickInterval);

    _timer = Timer(
      scheduledTickAt.difference(_readDeviceTime()),
      () => _tick(scheduledTickAt),
    );
  }

  void _tick(DateTime scheduledTickAt) {
    final delay = _readDeviceTime().difference(scheduledTickAt);

    /* A timer paused for seconds (application in the background) catches up at once instead of tick by tick */
    final tickAt = delay < _tickInterval ? scheduledTickAt : _readDeviceTime();

    _lastTickAt = tickAt;
    _scheduleTickAfter(tickAt);
    notifyListeners();
  }
}

/// Rebuilds its content every second with the current time of the server.
///
/// Only the content built by [builder] is rebuilt, so it should be as small as possible:
/// typically the text of a stopwatch. Content that is not displayed stops following the time
/// until it is displayed again: a screen covered by another one, or a tab that is not selected.
class LiveClockBuilder extends ConsumerWidget {
  const LiveClockBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveClock = ref.watch(liveClockProvider);

    /* Flutter disables the tickers of what is not displayed: the time is then read once instead of every second */
    final isDisplayed = TickerMode.valuesOf(context).enabled;
    if (!isDisplayed) {
      return builder(context, liveClock.value);
    }

    return ValueListenableBuilder<DateTime>(
      valueListenable: liveClock,
      builder: (context, now, _) => builder(context, now),
    );
  }
}
