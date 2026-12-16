import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';

part 'race_event.freezed.dart';

/// An edition of the sporting event followed by the application, with its races.
@freezed
abstract class RaceEvent with _$RaceEvent {
  const RaceEvent._();

  const factory RaceEvent({
    required String id,
    required int year,
    required String name,

    /// True for the edition whose results are read live from the timing system.
    /// The results of the other editions never change.
    required bool isLive,

    /// Difference between the clock of the server and the clock of the device.
    /// Adding it to the time of the device gives the time used by the timing data.
    required Duration clockOffset,

    /// Moment the server last received data from the timing system.
    required DateTime lastUpdatedAt,

    /// Interval at which the timing data changes: refreshing more often is useless.
    required Duration refreshInterval,

    /// Length of a lap in kilometers, null while no team completed a lap.
    required double? lapLengthKm,
    required List<Race> races,
  }) = _RaceEvent;

  /// Finds a race from its identifier, null when the event has no such race.
  Race? findRace(String raceId) {
    for (final race in races) {
      if (race.id == raceId) {
        return race;
      }
    }

    return null;
  }
}
