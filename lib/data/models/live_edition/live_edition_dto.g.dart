// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_edition_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LiveEditionDto _$LiveEditionDtoFromJson(Map<String, dynamic> json) =>
    _LiveEditionDto(
      eventId: json['eventId'] as String,
      eventName: json['eventName'] as String,
      raceDate: json['raceDate'] as String,
      rankingUrl: json['rankingUrl'] as String,
      lapsUrl: json['lapsUrl'] as String,
      timingState: $enumDecode(_$TimingStateEnumMap, json['timingState']),
      teamsCount: (json['teamsCount'] as num).toInt(),
    );

Map<String, dynamic> _$LiveEditionDtoToJson(_LiveEditionDto instance) =>
    <String, dynamic>{
      'eventId': instance.eventId,
      'eventName': instance.eventName,
      'raceDate': instance.raceDate,
      'rankingUrl': instance.rankingUrl,
      'lapsUrl': instance.lapsUrl,
      'timingState': _$TimingStateEnumMap[instance.timingState]!,
      'teamsCount': instance.teamsCount,
    };

const _$TimingStateEnumMap = {
  TimingState.available: 'available',
  TimingState.lapsUnavailable: 'lapsUnavailable',
  TimingState.unavailable: 'unavailable',
  TimingState.over: 'over',
};

_LiveEditionSettingsDto _$LiveEditionSettingsDtoFromJson(
  Map<String, dynamic> json,
) => _LiveEditionSettingsDto(
  eventId: json['eventId'] as String,
  eventName: json['eventName'] as String,
  raceDate: json['raceDate'] as String,
  rankingUrl: json['rankingUrl'] as String,
  lapsUrl: json['lapsUrl'] as String,
);

Map<String, dynamic> _$LiveEditionSettingsDtoToJson(
  _LiveEditionSettingsDto instance,
) => <String, dynamic>{
  'eventId': instance.eventId,
  'eventName': instance.eventName,
  'raceDate': instance.raceDate,
  'rankingUrl': instance.rankingUrl,
  'lapsUrl': instance.lapsUrl,
};

_RaceresultListsDto _$RaceresultListsDtoFromJson(Map<String, dynamic> json) =>
    _RaceresultListsDto(
      eventName: json['eventName'] as String,
      raceDate: json['raceDate'] as String?,
      rankingUrl: json['rankingUrl'] as String,
      lapsUrl: json['lapsUrl'] as String,
    );

Map<String, dynamic> _$RaceresultListsDtoToJson(_RaceresultListsDto instance) =>
    <String, dynamic>{
      'eventName': instance.eventName,
      'raceDate': instance.raceDate,
      'rankingUrl': instance.rankingUrl,
      'lapsUrl': instance.lapsUrl,
    };
