// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'race_event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RaceDto _$RaceDtoFromJson(Map<String, dynamic> json) => _RaceDto(
  id: json['id'] as String,
  startAt: json['startAt'] as String?,
  durationMs: (json['durationMs'] as num?)?.toInt(),
  teamsCount: (json['teamsCount'] as num).toInt(),
);

Map<String, dynamic> _$RaceDtoToJson(_RaceDto instance) => <String, dynamic>{
  'id': instance.id,
  'startAt': instance.startAt,
  'durationMs': instance.durationMs,
  'teamsCount': instance.teamsCount,
};

_RaceEventDto _$RaceEventDtoFromJson(Map<String, dynamic> json) =>
    _RaceEventDto(
      id: json['id'] as String,
      year: (json['year'] as num).toInt(),
      name: json['name'] as String,
      isLive: json['isLive'] as bool,
      serverTime: json['serverTime'] as String,
      lastUpdatedAt: json['lastUpdatedAt'] as String,
      refreshIntervalSeconds: (json['refreshIntervalSeconds'] as num).toInt(),
      lapLengthKm: (json['lapLengthKm'] as num?)?.toDouble(),
      races: (json['races'] as List<dynamic>)
          .map((e) => RaceDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RaceEventDtoToJson(_RaceEventDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'year': instance.year,
      'name': instance.name,
      'isLive': instance.isLive,
      'serverTime': instance.serverTime,
      'lastUpdatedAt': instance.lastUpdatedAt,
      'refreshIntervalSeconds': instance.refreshIntervalSeconds,
      'lapLengthKm': instance.lapLengthKm,
      'races': instance.races,
    };
