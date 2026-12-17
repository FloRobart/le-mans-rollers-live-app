import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';

extension RaceDtoMapper on RaceDto {
  Race toDomain() {
    final start = startAt;
    final raceDuration = durationMs;

    return Race(
      id: id,
      startAt: start == null ? null : DateTime.parse(start),
      duration: raceDuration == null
          ? null
          : Duration(milliseconds: raceDuration),
      teamsCount: teamsCount,
    );
  }
}

extension RaceEventDtoMapper on RaceEventDto {
  /// Converts the event, [receivedAround] being the time of the device when the server answered.
  RaceEvent toDomain({required DateTime receivedAround}) {
    return RaceEvent(
      id: id,
      year: year,
      name: name,
      isLive: isLive,
      clockOffset: DateTime.parse(serverTime).difference(receivedAround),
      lastUpdatedAt: DateTime.parse(lastUpdatedAt),
      refreshInterval: Duration(seconds: refreshIntervalSeconds),
      lapLengthKm: lapLengthKm,
      races: races.map((race) => race.toDomain()).toList(),
    );
  }
}
