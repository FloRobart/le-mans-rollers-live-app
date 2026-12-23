import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_edition.freezed.dart';

/// What the timing system currently provides for the live edition.
enum TimingState {
  /// The ranking and the laps.
  available,

  /// The ranking only.
  lapsUnavailable,

  /// Nothing: the last saved results are displayed, if there are any.
  unavailable,

  /// The race ended more than a week ago: the timing system is not read anymore.
  over,
}

/// Settings of the live edition, that an administrator can change.
@freezed
abstract class LiveEditionSettings with _$LiveEditionSettings {
  const factory LiveEditionSettings({
    /// Identifier under which the favorites are stored, different for each edition.
    required String eventId,
    required String eventName,

    /// Day of the start of the race. Its year identifies the edition.
    required DateTime raceDate,
    required String rankingUrl,

    /// Empty while the timing company does not publish the laps.
    required String lapsUrl,
  }) = _LiveEditionSettings;
}

/// The live edition as seen by an administrator.
@freezed
abstract class LiveEdition with _$LiveEdition {
  const factory LiveEdition({
    required LiveEditionSettings settings,
    required TimingState timingState,

    /// Number of teams in the ranking of the timing system, 0 when it is not read.
    required int teamsCount,
  }) = _LiveEdition;
}

/// Lists found on RaceResult from the number of an event.
@freezed
abstract class RaceresultLists with _$RaceresultLists {
  const factory RaceresultLists({
    required String eventName,

    /// First day of the event, null when RaceResult does not give it.
    required DateTime? raceDate,
    required String rankingUrl,
    required String lapsUrl,
  }) = _RaceresultLists;
}
