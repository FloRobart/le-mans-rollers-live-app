// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lap_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LapDto _$LapDtoFromJson(Map<String, dynamic> json) => _LapDto(
  lapNumber: (json['lapNumber'] as num).toInt(),
  passageAt: json['passageAt'] as String,
  lapTimeMs: (json['lapTimeMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$LapDtoToJson(_LapDto instance) => <String, dynamic>{
  'lapNumber': instance.lapNumber,
  'passageAt': instance.passageAt,
  'lapTimeMs': instance.lapTimeMs,
};
