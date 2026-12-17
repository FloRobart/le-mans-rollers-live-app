import 'package:flutter_test/flutter_test.dart';
import 'package:le_mans_rollers_live_app/utils/duration_formatter.dart';

void main() {
  group('formatStopwatch', () {
    test('shows minutes and seconds under an hour', () {
      expect(formatStopwatch(const Duration(minutes: 4, seconds: 12)), '4:12');
      expect(formatStopwatch(const Duration(seconds: 7)), '0:07');
    });

    test('shows the hours from one hour', () {
      expect(
        formatStopwatch(const Duration(hours: 14, minutes: 5, seconds: 45)),
        '14:05:45',
      );
    });

    test('never shows a negative time', () {
      expect(formatStopwatch(const Duration(seconds: -3)), '0:00');
    });
  });

  group('formatLapTime', () {
    test('shows the hundredths of a second', () {
      expect(
        formatLapTime(
          const Duration(minutes: 6, seconds: 25, milliseconds: 800),
        ),
        '6:25.80',
      );
      expect(
        formatLapTime(
          const Duration(minutes: 5, seconds: 53, milliseconds: 70),
        ),
        '5:53.07',
      );
    });

    test('shows the hours of a lap including a long break', () {
      expect(
        formatLapTime(
          const Duration(hours: 2, minutes: 16, seconds: 39, milliseconds: 540),
        ),
        '2:16:39.54',
      );
    });
  });

  group('formatDelta', () {
    test('shows a slower lap with a plus sign', () {
      expect(
        formatDelta(const Duration(seconds: 12, milliseconds: 340)),
        '+12.3 s',
      );
    });

    test('shows a faster lap with a minus sign', () {
      expect(
        formatDelta(const Duration(seconds: -3, milliseconds: -400)),
        '−3.4 s',
      );
    });

    test('shows minutes for a large difference', () {
      expect(formatDelta(const Duration(minutes: 1, seconds: 5)), '+1:05');
    });
  });
}
