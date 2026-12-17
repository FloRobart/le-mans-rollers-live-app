import 'dart:async';
import 'dart:math';

/// Largest exponent used to slow the polling down, to keep the computed delay within bounds.
const _maximumSlowdownExponent = 10;

/// Runs a task again and again, waiting longer between two runs while the task keeps failing.
///
/// The slowdown protects both the battery of the device and a server in trouble,
/// while a single success brings the normal pace back.
class Poller {
  Poller({
    required this.task,
    required this.interval,
    this.maximumInterval = const Duration(minutes: 1),
  });

  /// Task to run. It returns true when it succeeded.
  final Future<bool> Function() task;

  /// Gives the delay between two runs. It is read before each run, so it can change over time.
  final Duration Function() interval;

  /// Longest delay between two runs while the task is failing.
  final Duration maximumInterval;

  Timer? _timer;
  int _consecutiveFailures = 0;
  bool _isActive = false;
  bool _isTaskRunning = false;
  bool _isDisposed = false;

  /// Runs the task immediately, then keeps running it at the configured pace.
  void resume() {
    if (_isDisposed || _isActive) {
      return;
    }

    _isActive = true;
    runNow();
  }

  /// Stops running the task until [resume] is called.
  void pause() {
    _isActive = false;
    _timer?.cancel();
  }

  /// Runs the task right away, without waiting for the next scheduled run.
  Future<void> runNow() async {
    if (_isDisposed || _isTaskRunning) {
      return;
    }

    _timer?.cancel();
    _isTaskRunning = true;

    final hasSucceeded = await _runTask();

    _isTaskRunning = false;
    _consecutiveFailures = hasSucceeded ? 0 : _consecutiveFailures + 1;
    _scheduleNextRun();
  }

  void dispose() {
    _isDisposed = true;
    pause();
  }

  /// A task that throws is a task that failed: the polling must survive it.
  Future<bool> _runTask() async {
    try {
      return await task();
    } catch (_) {
      return false;
    }
  }

  void _scheduleNextRun() {
    if (_isDisposed || !_isActive) {
      return;
    }

    _timer = Timer(_nextDelay(), runNow);
  }

  /// Doubles the delay after each consecutive failure, up to [maximumInterval].
  Duration _nextDelay() {
    if (_consecutiveFailures == 0) {
      return interval();
    }

    final slowdownFactor = pow(
      2,
      min(_consecutiveFailures, _maximumSlowdownExponent),
    ).toInt();
    final slowedDownDelay = interval() * slowdownFactor;

    return slowedDownDelay > maximumInterval
        ? maximumInterval
        : slowedDownDelay;
  }
}
