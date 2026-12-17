import 'package:freezed_annotation/freezed_annotation.dart';

part 'race_event_dto.freezed.dart';
part 'race_event_dto.g.dart';

/// A race as sent by the API: duration in milliseconds, date as an ISO 8601 string.
@freezed
abstract class RaceDto with _$RaceDto {
  const factory RaceDto({
    required String id,
    required String? startAt,
    required int? durationMs,
    required int teamsCount,
  }) = _RaceDto;

  factory RaceDto.fromJson(Map<String, dynamic> json) =>
      _$RaceDtoFromJson(json);
}

/// The event as sent by the API.
@freezed
abstract class RaceEventDto with _$RaceEventDto {
  const factory RaceEventDto({
    required String id,
    required int year,
    required String name,
    required bool isLive,
    required String serverTime,
    required String lastUpdatedAt,
    required int refreshIntervalSeconds,
    required double? lapLengthKm,
    required List<RaceDto> races,
  }) = _RaceEventDto;

  factory RaceEventDto.fromJson(Map<String, dynamic> json) =>
      _$RaceEventDtoFromJson(json);
}
