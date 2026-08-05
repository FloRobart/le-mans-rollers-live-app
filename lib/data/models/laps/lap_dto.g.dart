// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lap_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LapDto _$LapDtoFromJson(Map<String, dynamic> json) => _LapDto(
  dossard: json['dossard'] as String,
  pidTeam: json['pidTeam'] as String,
  lapNumber: (json['lapNumber'] as num).toInt(),
  totalTime: json['totalTime'] as String,
  lapTime: json['lapTime'] as String,
);

Map<String, dynamic> _$LapDtoToJson(_LapDto instance) => <String, dynamic>{
  'dossard': instance.dossard,
  'pidTeam': instance.pidTeam,
  'lapNumber': instance.lapNumber,
  'totalTime': instance.totalTime,
  'lapTime': instance.lapTime,
};
