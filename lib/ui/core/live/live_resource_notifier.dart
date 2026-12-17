import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/app_visibility.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/utils/poller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Base of the controllers keeping a [LiveResource] up to date.
///
/// A subclass only says what to load and how often. The refresh loop, the pause while the
/// application is hidden and the slowdown after failures are shared by every live data.
abstract class LiveResourceNotifier<T> extends Notifier<LiveResource<T>> {
  late Poller _poller;

  /// Loads a fresh value from the server.
  Future<T> load();

  /// Delay between two loads while the application is visible.
  Duration get refreshInterval;

  /// Tells whether the data keeps changing.
  ///
  /// Data that never changes, like the results of a past edition, is never refreshed once received:
  /// refreshing it would only cost battery and mobile data. Until then, its failed loads are retried.
  bool get keepsChanging => true;

  /// Tells whether freshly loaded data brings nothing new compared to the data already received.
  ///
  /// Subclasses override it for the data whose `==` only compares references, like lists.
  bool isSameData(T? receivedData, T loadedData) => receivedData == loadedData;

  @override
  LiveResource<T> build() {
    _poller = Poller(task: _reload, interval: () => refreshInterval);
    ref.onDispose(_poller.dispose);

    ref.listen(appIsVisibleProvider, (_, isVisible) {
      /* Coming back to the application refreshes at once: the data displayed may be minutes old */
      isVisible ? _poller.resume() : _poller.pause();
    }, fireImmediately: true);

    return LiveResource<T>();
  }

  /// Loads a fresh value right away, for example when the user asks for it.
  ///
  /// Data that never changes is not loaded again once received.
  Future<void> refresh() {
    return _poller.runNow();
  }

  /// Loads a fresh value and tells whether it succeeded.
  Future<bool> _reload() async {
    /* A rebuild (another edition chosen) keeps this notifier but replaces its ref:
       the result of a load started before belongs to the previous data and must be dropped */
    final loadRef = ref;

    try {
      final loadedData = await load();
      if (loadRef.mounted) {
        state = LiveResource<T>(
          data: _keepReceivedDataIfSame(loadedData),
          loadedAt: DateTime.now(),
        );
        _stopPollingIfNeverChanging();
      }

      return true;
    } catch (error) {
      debugPrint('$runtimeType: refresh failed: $error');
      if (loadRef.mounted) {
        state = state.withFailure();
      }

      return false;
    }
  }

  /// Data that never changes needs no refresh once received: the polling only had to retry its failed loads.
  void _stopPollingIfNeverChanging() {
    if (keepsChanging) {
      return;
    }

    _poller.dispose();
  }

  /// Keeps the object already received when the loaded data is identical: the widgets selecting it
  /// are then not rebuilt. A team completes a lap every few minutes, so most refreshes bring nothing new.
  T _keepReceivedDataIfSame(T loadedData) {
    final receivedData = state.data;
    if (state.isLoaded && isSameData(receivedData, loadedData)) {
      return receivedData as T;
    }

    return loadedData;
  }
}
