import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';

part 'live_edition_dto.freezed.dart';
part 'live_edition_dto.g.dart';

/// The live edition as sent by the API to an administrator.
@freezed
abstract class LiveEditionDto with _$LiveEditionDto {
  const factory LiveEditionDto({
    required String eventId,
    required String eventName,

    /// Formatted as "2026-07-11".
    required String raceDate,
    required String rankingUrl,
    required String lapsUrl,
    required TimingState timingState,
    required int teamsCount,
  }) = _LiveEditionDto;

  factory LiveEditionDto.fromJson(Map<String, dynamic> json) =>
      _$LiveEditionDtoFromJson(json);
}

/// The settings of the live edition as expected by the API.
@freezed
abstract class LiveEditionSettingsDto with _$LiveEditionSettingsDto {
  const factory LiveEditionSettingsDto({
    required String eventId,
    required String eventName,
    required String raceDate,
    required String rankingUrl,
    required String lapsUrl,
  }) = _LiveEditionSettingsDto;

  factory LiveEditionSettingsDto.fromJson(Map<String, dynamic> json) =>
      _$LiveEditionSettingsDtoFromJson(json);
}

/// The lists found by the API on RaceResult.
@freezed
abstract class RaceresultListsDto with _$RaceresultListsDto {
  const factory RaceresultListsDto({
    required String eventName,
    required String? raceDate,
    required String rankingUrl,
    required String lapsUrl,
  }) = _RaceresultListsDto;

  factory RaceresultListsDto.fromJson(Map<String, dynamic> json) =>
      _$RaceresultListsDtoFromJson(json);
}
