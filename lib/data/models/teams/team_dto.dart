import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:le_mans_roller_live_app/data/models/laps/lap_dto.dart';

part 'team_dto.freezed.dart';
part 'team_dto.g.dart';

@freezed
abstract class TeamDto with _$TeamDto {
  const factory TeamDto({
    required String dossard,
    required String pidTeam,
    required int generalRank,
    required String teamName,
    required String nationalityImage,
    required int lapsCount,
    required double distance,
    required double averageSpeed,
    required String totalTime,
    required String category,
    required List<LapDto> laps,
  }) = _TeamDto;

  factory TeamDto.fromJson(Map<String, dynamic> json) =>
      _$TeamDtoFromJson(json);
}
