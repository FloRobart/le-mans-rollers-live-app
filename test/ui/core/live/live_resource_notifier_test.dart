import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/app_visibility.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource_notifier.dart';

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
  bool isSameData(List<int>? receivedData, List<int> loadedData) =>
      listEquals(receivedData, loadedData);
}

/// Data that never changes once loaded, like the results of a past edition.
class _ScriptedFixedData extends _ScriptedLiveData {
  _ScriptedFixedData(super._loadedValues, {this.failuresBeforeSuccess = 0});

  /// Number of loads failing before the first success, like while the network is down.
  final int failuresBeforeSuccess;
  int _failedLoadsCount = 0;

  @override
  bool get keepsChanging => false;

  @override
  Future<List<int>> load() async {
    if (_failedLoadsCount < failuresBeforeSuccess) {
      _failedLoadsCount++;
      throw Exception('The network is down');
    }

    return super.load();
  }
}

/// Source of the data, changed by the tests to rebuild what depends on it.
final _sourceProvider = NotifierProvider<_Source, int>(_Source.new);

class _Source extends Notifier<int> {
  @override
  int build() => 1;

  void change() => state++;
}

/// Load of the first source, slower than the loads of the next sources.
const _firstSourceLoadDuration = Duration(seconds: 5);
const _nextSourcesLoadDuration = Duration(seconds: 1);

/// Live data loaded from the current source, rebuilt when the source changes.
class _SourceFollowingData extends LiveResourceNotifier<int> {
  @override
  Duration get refreshInterval => _refreshInterval;

  @override
  LiveResource<int> build() {
    ref.watch(_sourceProvider);

    return super.build();
  }

  @override
  Future<int> load() async {
    final source = ref.read(_sourceProvider);
    await Future<void>.delayed(
      source == 1 ? _firstSourceLoadDuration : _nextSourcesLoadDuration,
    );

    return source;
  }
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
        final liveDataProvider =
            NotifierProvider<_ScriptedLiveData, LiveResource<List<int>>>(
              () => _ScriptedLiveData([
                [1, 2],
                [1, 2],
                [1, 2, 3],
              ]),
            );
        final container = ProviderContainer(
          overrides: [appIsVisibleProvider.overrideWith(_AlwaysVisibleApp.new)],
        );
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

    test('loads once the data that never changes', () {
      fakeAsync((async) {
        final fixedDataProvider =
            NotifierProvider<_ScriptedFixedData, LiveResource<List<int>>>(
              () => _ScriptedFixedData([
                [1, 2],
                [1, 2, 3],
              ]),
            );
        final container = ProviderContainer(
          overrides: [appIsVisibleProvider.overrideWith(_AlwaysVisibleApp.new)],
        );

        container.listen(fixedDataProvider, (_, _) {});
        async.elapse(_refreshInterval * 3);

        expect(container.read(fixedDataProvider).data, [1, 2]);
        expect(container.read(fixedDataProvider.notifier)._loadsCount, 1);

        container.dispose();
      });
    });

    test(
      'retries the data that never changes until it is received, then never loads it again',
      () {
        fakeAsync((async) {
          final fixedDataProvider =
              NotifierProvider<_ScriptedFixedData, LiveResource<List<int>>>(
                () => _ScriptedFixedData([
                  [1, 2],
                  [1, 2, 3],
                ], failuresBeforeSuccess: 1),
              );
          final container = ProviderContainer(
            overrides: [
              appIsVisibleProvider.overrideWith(_AlwaysVisibleApp.new),
            ],
          );

          container.listen(fixedDataProvider, (_, _) {});
          async.flushMicrotasks();
          expect(container.read(fixedDataProvider).hasFailed, isTrue);

          /* After a failure the next load is slowed down, never beyond one minute */
          async.elapse(const Duration(minutes: 1));
          expect(container.read(fixedDataProvider).data, [1, 2]);

          async.elapse(_refreshInterval * 3);
          expect(container.read(fixedDataProvider.notifier)._loadsCount, 1);

          container.dispose();
        });
      },
    );

    test(
      'drops a load started before a rebuild, even when it ends after the load of the new data',
      () {
        fakeAsync((async) {
          final followingDataProvider =
              NotifierProvider<_SourceFollowingData, LiveResource<int>>(
                _SourceFollowingData.new,
              );
          final container = ProviderContainer(
            overrides: [
              appIsVisibleProvider.overrideWith(_AlwaysVisibleApp.new),
            ],
          );

          container.listen(followingDataProvider, (_, _) {});
          async.elapse(_nextSourcesLoadDuration);
          container.read(_sourceProvider.notifier).change();
          async.flushMicrotasks();

          /* The load of the new source ends first, then the load of the first source ends */
          async.elapse(_nextSourcesLoadDuration);
          expect(container.read(followingDataProvider).data, 2);

          async.elapse(_firstSourceLoadDuration);
          expect(container.read(followingDataProvider).data, 2);

          container.dispose();
        });
      },
    );
  });
}
