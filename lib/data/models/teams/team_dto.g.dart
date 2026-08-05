// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamDto _$TeamDtoFromJson(Map<String, dynamic> json) => _TeamDto(
  dossard: json['dossard'] as String,
  pidTeam: json['pidTeam'] as String,
  generalRank: (json['generalRank'] as num).toInt(),
  teamName: json['teamName'] as String,
  nationalityImage: json['nationalityImage'] as String,
  lapsCount: (json['lapsCount'] as num).toInt(),
  distance: (json['distance'] as num).toDouble(),
  averageSpeed: (json['averageSpeed'] as num).toDouble(),
  totalTime: json['totalTime'] as String,
  category: json['category'] as String,
  laps: (json['laps'] as List<dynamic>)
      .map((e) => LapDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$TeamDtoToJson(_TeamDto instance) => <String, dynamic>{
  'dossard': instance.dossard,
  'pidTeam': instance.pidTeam,
  'generalRank': instance.generalRank,
  'teamName': instance.teamName,
  'nationalityImage': instance.nationalityImage,
  'lapsCount': instance.lapsCount,
  'distance': instance.distance,
  'averageSpeed': instance.averageSpeed,
  'totalTime': instance.totalTime,
  'category': instance.category,
  'laps': instance.laps,
};
