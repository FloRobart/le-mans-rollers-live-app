import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_roller_live_app/ui/core/live/app_visibility.dart';
import 'package:le_mans_roller_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_roller_live_app/ui/core/live/live_resource_notifier.dart';

const _refreshInterval = Duration(seconds: 10);

/// Live data receiving, at each refresh, the next values of a script.
class _ScriptedLiveData extends LiveResourceNotifier<List<int>> {
  _ScriptedLiveData(this._loadedValues);

  final List<List<int>> _loadedValues;
  int _loadsCount = 0;

  @override
  Duration get refreshInterval => _refreshInterval;

  @override
  Future<List<int>> load() async {
    final loadedValues = _loadedValues[_loadsCount];
    _loadsCount++;

    return loadedValues;
  }

  @override
  bool isSameData(List<int>? receivedData, List<int> loadedData) => listEquals(receivedData, loadedData);
}

/// The tests run without the lifecycle of a real application: it is always visible.
class _AlwaysVisibleApp extends AppVisibility {
  @override
  bool build() => true;
}

void main() {
  group('LiveResourceNotifier', () {
    test('keeps the data already received when a refresh brings nothing new', () {
      fakeAsync((async) {
        final liveDataProvider = NotifierProvider<_ScriptedLiveData, LiveResource<List<int>>>(
          () => _ScriptedLiveData([
            [1, 2],
            [1, 2],
            [1, 2, 3],
          ]),
        );
        final container = ProviderContainer(overrides: [appIsVisibleProvider.overrideWith(_AlwaysVisibleApp.new)]);
        final notifiedData = <List<int>?>[];

        container.listen(
          liveDataProvider.select((liveData) => liveData.data),
          (_, data) => notifiedData.add(data),
        );
        async.elapse(_refreshInterval * 2);

        /* The second refresh brought the same values: what displays them is not notified again */
        expect(notifiedData, [
          [1, 2],
          [1, 2, 3],
        ]);

        container.dispose();
      });
    });
  });
}
