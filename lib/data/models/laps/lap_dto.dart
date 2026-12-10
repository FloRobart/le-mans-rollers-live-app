import 'package:freezed_annotation/freezed_annotation.dart';

part 'lap_dto.freezed.dart';
part 'lap_dto.g.dart';

/// A lap as sent by the API: duration in milliseconds, date as an ISO 8601 string.
@freezed
abstract class LapDto with _$LapDto {
  const factory LapDto({
    required int lapNumber,
    required String passageAt,
    required int? lapTimeMs,
  }) = _LapDto;

  factory LapDto.fromJson(Map<String, dynamic> json) => _$LapDtoFromJson(json);
}
