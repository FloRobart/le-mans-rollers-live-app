import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_clock.dart';

final _startTime = DateTime.utc(2026, 6, 27, 18);
const _oneSecond = Duration(seconds: 1);

void main() {
  group('LiveClock', () {
    test(
      'moves forward by exactly one second at each tick, even when a tick fires late',
      () {
        fakeAsync((async) {
          final liveClock = LiveClock(
            readDeviceTime: async.getClock(_startTime).now,
          );
          final displayedTimes = <DateTime>[];
          liveClock.addListener(() => displayedTimes.add(liveClock.value));

          async.elapse(_oneSecond);

          /* The device is busy and runs nothing for 1.4 s: the next tick fires 400 ms late */
          async.elapseBlocking(const Duration(milliseconds: 1400));
          async.elapse(_oneSecond);

          expect(displayedTimes, [
            _startTime.add(_oneSecond),
            _startTime.add(_oneSecond * 2),
            _startTime.add(_oneSecond * 3),
          ]);

          liveClock.dispose();
        });
      },
    );

    test('catches up at once after its timer was paused for seconds', () {
      fakeAsync((async) {
        final liveClock = LiveClock(
          readDeviceTime: async.getClock(_startTime).now,
        );
        final displayedTimes = <DateTime>[];
        liveClock.addListener(() => displayedTimes.add(liveClock.value));

        async.elapse(_oneSecond);

        /* The application goes to the background: its timers are paused for ten seconds */
        async.elapseBlocking(const Duration(seconds: 10));
        async.elapse(_oneSecond);

        expect(displayedTimes, [
          _startTime.add(_oneSecond),
          _startTime.add(const Duration(seconds: 11)),
          _startTime.add(const Duration(seconds: 12)),
        ]);

        liveClock.dispose();
      });
    });

    test(
      'applies only the corrections of the offset large enough to matter',
      () {
        final liveClock = LiveClock(readDeviceTime: () => _startTime);

        liveClock.correctOffset(const Duration(milliseconds: 300));
        expect(liveClock.value, _startTime);

        liveClock.correctOffset(const Duration(seconds: 2));
        expect(liveClock.value, _startTime.add(const Duration(seconds: 2)));

        liveClock.correctOffset(const Duration(milliseconds: 2200));
        expect(liveClock.offset, const Duration(seconds: 2));

        liveClock.dispose();
      },
    );

    test('ticks only while something listens to it', () {
      fakeAsync((async) {
        final deviceClock = async.getClock(_startTime);
        final liveClock = LiveClock(readDeviceTime: deviceClock.now);
        var ticksCount = 0;
        void countTick() => ticksCount++;

        liveClock.addListener(countTick);
        async.elapse(_oneSecond * 3);
        liveClock.removeListener(countTick);

        expect(ticksCount, 3);
        expect(async.pendingTimers, isEmpty);

        /* Without any listener, the time is read from the device at each call */
        async.elapse(const Duration(milliseconds: 1500));
        expect(liveClock.value, deviceClock.now());

        liveClock.dispose();
      });
    });
  });
}
