// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teams_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaginationDto _$PaginationDtoFromJson(Map<String, dynamic> json) =>
    _PaginationDto(
      page: (json['page'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      hasNextPage: json['hasNextPage'] as bool,
    );

Map<String, dynamic> _$PaginationDtoToJson(_PaginationDto instance) =>
    <String, dynamic>{
      'page': instance.page,
      'totalPages': instance.totalPages,
      'hasNextPage': instance.hasNextPage,
    };

_TeamsPageDto _$TeamsPageDtoFromJson(Map<String, dynamic> json) =>
    _TeamsPageDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => TeamDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: PaginationDto.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$TeamsPageDtoToJson(_TeamsPageDto instance) =>
    <String, dynamic>{'data': instance.data, 'pagination': instance.pagination};
