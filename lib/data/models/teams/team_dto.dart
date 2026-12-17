import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_dto.freezed.dart';
part 'team_dto.g.dart';

/// A team as sent by the API: durations in milliseconds, dates as ISO 8601 strings.
@freezed
abstract class TeamDto with _$TeamDto {
  const factory TeamDto({
    required String dossard,
    required String pidTeam,
    required String race,
    required int? generalRank,
    required String teamName,
    required String? nationalityCode,
    required String category,
    required int? categoryRank,
    required int lapsCount,
    required double distanceKm,
    required double averageSpeedKmh,
    required int totalTimeMs,
    required String? lastPassageAt,
    required int? lastLapTimeMs,
    required int? bestLapTimeMs,
  }) = _TeamDto;

  factory TeamDto.fromJson(Map<String, dynamic> json) =>
      _$TeamDtoFromJson(json);
}
