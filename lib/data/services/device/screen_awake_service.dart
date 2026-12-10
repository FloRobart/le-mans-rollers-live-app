import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Provides the [ScreenAwakeService].
final screenAwakeServiceProvider = Provider<ScreenAwakeService>((ref) {
  return const ScreenAwakeService();
});

/// Prevents the screen of the device from turning off.
///
/// A coach reads the stopwatch at a glance, hands busy: the screen must not lock by itself.
/// Keeping the screen on is a comfort: where it is not supported, the failure is ignored.
class ScreenAwakeService {
  const ScreenAwakeService();

  Future<void> keepAwake() async {
    try {
      await WakelockPlus.enable();
    } catch (error) {
      debugPrint('ScreenAwakeService: unable to keep the screen on: $error');
    }
  }

  /// Lets the screen turn off again according to the settings of the device.
  Future<void> release() async {
    try {
      await WakelockPlus.disable();
    } catch (error) {
      debugPrint('ScreenAwakeService: unable to release the screen: $error');
    }
  }
}
