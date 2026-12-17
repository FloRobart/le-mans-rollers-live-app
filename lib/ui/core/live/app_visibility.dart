import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tells whether the application is currently visible to the user.
///
/// A hidden application (background tab, locked phone) stops refreshing its data:
/// it saves battery and mobile data during an event that lasts a whole day.
final appIsVisibleProvider = NotifierProvider<AppVisibility, bool>(
  AppVisibility.new,
);

class AppVisibility extends Notifier<bool> {
  @override
  bool build() {
    final listener = AppLifecycleListener(
      onStateChange: (lifecycleState) => state = _isVisible(lifecycleState),
    );
    ref.onDispose(listener.dispose);

    return _isVisible(WidgetsBinding.instance.lifecycleState);
  }

  /// A window that merely lost the focus is still on screen: only hidden states stop the refresh.
  bool _isVisible(AppLifecycleState? lifecycleState) {
    return lifecycleState == null ||
        lifecycleState == AppLifecycleState.resumed ||
        lifecycleState == AppLifecycleState.inactive;
  }
}
