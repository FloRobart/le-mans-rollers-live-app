import 'package:freezed_annotation/freezed_annotation.dart';

part 'edition_dto.freezed.dart';
part 'edition_dto.g.dart';

/// An edition of the event as sent by the API.
@freezed
abstract class EditionDto with _$EditionDto {
  const factory EditionDto({
    required int year,
    required String name,
    required bool isLive,
  }) = _EditionDto;

  factory EditionDto.fromJson(Map<String, dynamic> json) =>
      _$EditionDtoFromJson(json);
}

/// The editions sent by the API, the most recent first.
@freezed
abstract class EditionsDto with _$EditionsDto {
  const factory EditionsDto({required List<EditionDto> data}) = _EditionsDto;

  factory EditionsDto.fromJson(Map<String, dynamic> json) =>
      _$EditionsDtoFromJson(json);
}
