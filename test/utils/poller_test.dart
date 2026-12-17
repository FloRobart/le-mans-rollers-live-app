import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/utils/poller.dart';

const _interval = Duration(seconds: 10);

void main() {
  group('Poller', () {
    test('runs the task immediately, then at each interval', () {
      fakeAsync((async) {
        var runsCount = 0;
        final poller = Poller(
          task: () async => ++runsCount > 0,
          interval: () => _interval,
        );

        poller.resume();
        async.flushMicrotasks();
        expect(runsCount, 1);

        async.elapse(_interval * 3);
        expect(runsCount, 4);

        poller.dispose();
      });
    });

    test('stops while paused and runs at once when resumed', () {
      fakeAsync((async) {
        var runsCount = 0;
        final poller = Poller(
          task: () async => ++runsCount > 0,
          interval: () => _interval,
        );

        poller.resume();
        async.flushMicrotasks();
        poller.pause();
        async.elapse(_interval * 5);
        expect(runsCount, 1);

        poller.resume();
        async.flushMicrotasks();
        expect(runsCount, 2);

        poller.dispose();
      });
    });

    test(
      'waits longer and longer while the task fails, up to the maximum interval',
      () {
        fakeAsync((async) {
          final runTimes = <Duration>[];
          final poller = Poller(
            task: () async {
              runTimes.add(async.elapsed);
              return false;
            },
            interval: () => _interval,
            maximumInterval: const Duration(seconds: 60),
          );

          poller.resume();
          async.elapse(const Duration(minutes: 4));

          /* Delays after each failure: 20 s, 40 s, then 60 s at most */
          expect(runTimes.take(5), const [
            Duration.zero,
            Duration(seconds: 20),
            Duration(seconds: 60),
            Duration(seconds: 120),
            Duration(seconds: 180),
          ]);

          poller.dispose();
        });
      },
    );

    test('goes back to the normal pace after a success', () {
      fakeAsync((async) {
        final results = [false, false, true, true];
        final runTimes = <Duration>[];
        final poller = Poller(
          task: () async {
            runTimes.add(async.elapsed);
            return results[runTimes.length - 1];
          },
          interval: () => _interval,
        );

        poller.resume();
        async.elapse(const Duration(seconds: 75));
        poller.dispose();

        expect(runTimes, const [
          Duration.zero,
          Duration(seconds: 20),
          Duration(seconds: 60),
          Duration(seconds: 70),
        ]);
      });
    });

    test('survives a task that throws', () {
      fakeAsync((async) {
        var runsCount = 0;
        final poller = Poller(
          task: () async {
            runsCount++;
            throw StateError('network down');
          },
          interval: () => _interval,
        );

        poller.resume();
        async.elapse(const Duration(seconds: 25));
        expect(runsCount, 2);

        poller.dispose();
      });
    });
  });
}
