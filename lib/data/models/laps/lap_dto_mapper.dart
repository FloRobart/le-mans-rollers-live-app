import 'package:le_mans_rollers_live_app/data/models/laps/lap_dto.dart';
import 'package:le_mans_rollers_live_app/domain/models/laps/lap.dart';

extension LapDtoMapper on LapDto {
  Lap toDomain() {
    final lapTime = lapTimeMs;

    return Lap(
      lapNumber: lapNumber,
      passageAt: DateTime.parse(passageAt),
      lapTime: lapTime == null ? null : Duration(milliseconds: lapTime),
    );
  }
}
