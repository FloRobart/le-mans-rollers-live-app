import 'package:flutter/foundation.dart';

/// Data refreshed regularly from the server, with what the user needs to know about its freshness.
///
/// Unlike a simple loading/error/data state, a failed refresh does not discard the data already
/// displayed: during a race, slightly old lap times are far more useful than an error screen.
@immutable
class LiveResource<T> {
  const LiveResource({this.data, this.loadedAt, this.hasFailed = false});

  /// Last data received from the server. It can be null even once loaded when [T] is nullable.
  final T? data;

  /// Moment the data was last received, null while nothing was ever received.
  final DateTime? loadedAt;

  /// Tells whether the last attempt to refresh the data failed.
  final bool hasFailed;

  bool get isLoaded => loadedAt != null;

  /// Tells whether the very first load is still in progress.
  bool get isLoading => !isLoaded && !hasFailed;

  LiveResource<T> withFailure() {
    return LiveResource<T>(data: data, loadedAt: loadedAt, hasFailed: true);
  }

  @override
  bool operator ==(Object other) {
    return other is LiveResource<T> &&
        other.data == data &&
        other.loadedAt == loadedAt &&
        other.hasFailed == hasFailed;
  }

  @override
  int get hashCode => Object.hash(data, loadedAt, hasFailed);
}
