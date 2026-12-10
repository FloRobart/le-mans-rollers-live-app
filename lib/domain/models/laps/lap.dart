import 'package:freezed_annotation/freezed_annotation.dart';

part 'lap.freezed.dart';

/// A lap completed by a team.
@freezed
abstract class Lap with _$Lap {
  const factory Lap({
    required int lapNumber,

    /// Moment the team crossed the line at the end of the lap.
    required DateTime passageAt,

    /// Duration of the lap, null when the timing system cannot tell it.
    required Duration? lapTime,
  }) = _Lap;
}
