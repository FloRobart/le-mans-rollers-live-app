// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamDto _$TeamDtoFromJson(Map<String, dynamic> json) => _TeamDto(
  dossard: json['dossard'] as String,
  pidTeam: json['pidTeam'] as String,
  race: json['race'] as String,
  generalRank: (json['generalRank'] as num?)?.toInt(),
  teamName: json['teamName'] as String,
  nationalityCode: json['nationalityCode'] as String?,
  category: json['category'] as String,
  categoryRank: (json['categoryRank'] as num?)?.toInt(),
  lapsCount: (json['lapsCount'] as num).toInt(),
  distanceKm: (json['distanceKm'] as num).toDouble(),
  averageSpeedKmh: (json['averageSpeedKmh'] as num).toDouble(),
  totalTimeMs: (json['totalTimeMs'] as num).toInt(),
  lastPassageAt: json['lastPassageAt'] as String?,
  lastLapTimeMs: (json['lastLapTimeMs'] as num?)?.toInt(),
  bestLapTimeMs: (json['bestLapTimeMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$TeamDtoToJson(_TeamDto instance) => <String, dynamic>{
  'dossard': instance.dossard,
  'pidTeam': instance.pidTeam,
  'race': instance.race,
  'generalRank': instance.generalRank,
  'teamName': instance.teamName,
  'nationalityCode': instance.nationalityCode,
  'category': instance.category,
  'categoryRank': instance.categoryRank,
  'lapsCount': instance.lapsCount,
  'distanceKm': instance.distanceKm,
  'averageSpeedKmh': instance.averageSpeedKmh,
  'totalTimeMs': instance.totalTimeMs,
  'lastPassageAt': instance.lastPassageAt,
  'lastLapTimeMs': instance.lastLapTimeMs,
  'bestLapTimeMs': instance.bestLapTimeMs,
};
