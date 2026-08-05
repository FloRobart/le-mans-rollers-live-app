import 'package:freezed_annotation/freezed_annotation.dart';

part 'lap_dto.freezed.dart';
part 'lap_dto.g.dart';


@freezed
abstract class LapDto with _$LapDto {
  const factory LapDto({
    required String dossard,
    required String pidTeam,
    required int lapNumber,
    required String totalTime,
    required String lapTime,
  }) = _LapDto;

  factory LapDto.fromJson(Map<String, dynamic> json) =>
      _$LapDtoFromJson(json);
}
