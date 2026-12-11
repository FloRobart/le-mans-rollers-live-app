// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edition_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EditionDto _$EditionDtoFromJson(Map<String, dynamic> json) => _EditionDto(
  year: (json['year'] as num).toInt(),
  name: json['name'] as String,
  isLive: json['isLive'] as bool,
);

Map<String, dynamic> _$EditionDtoToJson(_EditionDto instance) =>
    <String, dynamic>{
      'year': instance.year,
      'name': instance.name,
      'isLive': instance.isLive,
    };

_EditionsDto _$EditionsDtoFromJson(Map<String, dynamic> json) => _EditionsDto(
  data: (json['data'] as List<dynamic>)
      .map((e) => EditionDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EditionsDtoToJson(_EditionsDto instance) =>
    <String, dynamic>{'data': instance.data};
